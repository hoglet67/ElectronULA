import argparse, re, sys
from pathlib import Path

SKIP_REF_RE = re.compile(r'^(?:R|RN|J|P|CN|CON|X)\d+', re.IGNORECASE)

def tokenize(text):
    text = re.sub(r'(?m)^\s*;.*$', '', text)
    return re.findall(r'\(|\)|"(?:\\.|[^\\"])*"|[^\s()"]+', text)

def parse_sexpr(tokens):
    stack, current = [], []
    for idx, tok in enumerate(tokens):
        if tok == '(':
            stack.append(current)
            current = []
        elif tok == ')':
            if not stack:
                raise ValueError(f"Unexpected ')' at token {idx}")
            finished = current
            current = stack.pop()
            current.append(finished)
        else:
            if tok.startswith('"') and tok.endswith('"'):
                tok = tok[1:-1].replace('\\"', '"')
            current.append(tok)
    return current

def sanitize(name):
    if not name:
        return "unnamed"
    name = re.sub(r'~\{([^}]+)\}', r'\1_n', name).replace('~', '_n')
    clean = re.sub(r'_+', '_', re.sub(r'[^a-zA-Z0-9_]', '_', name)).strip('_')
    if not clean:
        return "unnamed"
    return f"_{clean}" if clean[0].isdigit() else clean

def find_first(sexpr, key):
    if not isinstance(sexpr, list):
        return None
    if sexpr and sexpr[0] == key:
        return sexpr
    for item in sexpr:
        if isinstance(item, list):
            found = find_first(item, key)
            if found is not None:
                return found
    return None

def find_all(sexpr, key):
    if not isinstance(sexpr, list):
        return []
    return [i for i in sexpr if isinstance(i, list) and i and i[0] == key]

def is_global_net(net_block, raw_name):
    for item in net_block:
        if isinstance(item, list) and item:
            if item[0] in ("global_label", "glabel"):
                return True
            if item[0] == "property" and len(item) >= 3:
                if "global" in str(item[1]).lower() or "global" in str(item[2]).lower():
                    return True
    stripped = raw_name.lstrip('/')
    if not stripped or stripped.startswith(("Net-(", "unconnected-")):
        return False
    return not raw_name.startswith("/")

def should_skip_component(comp_block, ref):
    if SKIP_REF_RE.match(ref):
        return True
    libsource = find_first(comp_block, "libsource")
    if libsource:
        lib_b = find_first(libsource, "lib")
        part_b = find_first(libsource, "part")
        lib_name = lib_b[1].lower() if (lib_b and len(lib_b) > 1) else ""
        part_name = part_b[1].lower() if (part_b and len(part_b) > 1) else ""
        if "connector" in lib_name or part_name.startswith(("conn_", "r_", "rpack")):
            return True
    return False

def convert(netlist_path, output_path, top_module="top"):
    in_path = Path(netlist_path).expanduser().resolve()
    out_path = Path(output_path).expanduser().resolve()
    if not in_path.is_file():
        print(f"Error: Input file '{in_path}' not found.", file=sys.stderr)
        sys.exit(1)

    tree = parse_sexpr(tokenize(in_path.read_text(encoding="utf-8", errors="replace")))

    components = {}
    skipped_count = 0
    comp_sec = find_first(tree, "components")
    for comp in find_all(comp_sec, "comp"):
        ref_b, val_b = find_first(comp, "ref"), find_first(comp, "value")
        if ref_b and len(ref_b) > 1:
            ref = ref_b[1]
            if should_skip_component(comp, ref):
                skipped_count += 1
                continue
            val = val_b[1] if (val_b and len(val_b) > 1) else "UNKNOWN_PART"
            components[ref] = {"mod": sanitize(val), "inst": sanitize(ref), "pins": []}

    top_ports, candidate_wires, active_nets = set(), set(), set()
    gnd_nets = {"GND", "VSS", "0", "DGND", "AGND"}
    pwr_nets = {"VCC", "VDD", "3V3", "+3V3", "+3.3V", "5V", "+5V"}

    nets_sec = find_first(tree, "nets")
    for net in find_all(nets_sec, "net"):
        name_b = find_first(net, "name")
        net_name = name_b[1] if (name_b and len(name_b) > 1) else ""
        stripped = net_name.lstrip('/')
        upper = stripped.upper()

        if upper in gnd_nets:
            vnet = "1'b0"
        elif upper in pwr_nets:
            vnet = "1'b1"
        elif stripped.startswith("unconnected-"):
            vnet = ""
        else:
            vnet = sanitize(stripped)
            if upper not in (gnd_nets | pwr_nets) and is_global_net(net, net_name):
                top_ports.add(vnet)
            else:
                candidate_wires.add(vnet)

        for node in find_all(net, "node"):
            rb = find_first(node, "ref")
            pb = find_first(node, "pin")
            fb = find_first(node, "pinfunction")
            if rb and pb and len(rb) > 1 and len(pb) > 1 and rb[1] in components:
                components[rb[1]]["pins"].append({
                    "num": pb[1],
                    "func": fb[1] if (fb and len(fb) > 1) else "",
                    "net": vnet
                })
                if vnet and vnet not in ("1'b0", "1'b1"):
                    active_nets.add(vnet)

    # Keep only wires actually used by remaining components
    wires = (candidate_wires & active_nets) - top_ports

    for data in components.values():
        data["pins"].sort(key=lambda p: (0, int(p["num"])) if p["num"].isdigit() else (1, p["num"]))
        raw_names = [
            sanitize(p["func"]) if (p["func"] and p["func"] != "~")
            else sanitize(f"pin_{p['num']}" if p["num"].isdigit() else p["num"])
            for p in data["pins"]
        ]
        counts = {n: raw_names.count(n) for n in set(raw_names)}
        for p, base in zip(data["pins"], raw_names):
            p["port"] = f"{base}_{sanitize(p['num'])}" if counts[base] > 1 else base

    sorted_ports = sorted(top_ports)
    lines = ["// Auto-generated from KiCad 9 Netlist"]
    if sorted_ports:
        lines += [f"module {sanitize(top_module)} (", ",\n".join(f"  inout wire {p}" for p in sorted_ports), ");\n"]
    else:
        lines.append(f"module {sanitize(top_module)} ();\n")

    if wires:
        lines += ["  // Internal Wires"] + [f"  wire {w};" for w in sorted(wires)] + [""]

    lines.append("  // Component Instantiations")
    for _, data in sorted(components.items()):
        if not data["pins"]:
            lines.append(f"  {data['mod']} {data['inst']} ();\n")
        else:
            mappings = ",\n".join(f"    .{p['port']}({p['net']})" for p in data["pins"])
            lines += [f"  {data['mod']} {data['inst']} (", mappings, "  );\n"]
    lines.append("endmodule")

    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"Converted '{in_path.name}' -> '{out_path}' ({len(components)} components kept, {skipped_count} skipped, {len(sorted_ports)} top ports)")

if __name__ == "__main__":
    ap = argparse.ArgumentParser(description="Convert KiCad 9 netlist to Verilog.")
    ap.add_argument("input", help="Input KiCad .net file")
    ap.add_argument("output", help="Output Verilog .v file")
    ap.add_argument("--top", default=None, help="Top module name")
    args = ap.parse_args()
    convert(args.input, args.output, top_module=args.top or Path(args.input).stem)
