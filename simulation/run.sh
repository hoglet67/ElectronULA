#!/bin/bash -e

python3 kicad_to_verilog.py --top ElectronULA ../kicad/ElectronULA/ElectronULA.net ElectronULA.v
sed -i "s/inout wire VA/output wire VA/" ElectronULA.v
sed -i "s/inout/input/" ElectronULA.v
iverilog ElectronULA_tb.v ElectronULA.v primitives.v
./a.out
gtkwave dump.vcd  signals.gtkw
