#!/bin/bash -e

python3 kicad_to_verilog.py --top ElectronULA ../kicad/ElectronULA/ElectronULA.net ElectronULA.v
sed -i "s/inout wire CAPSLOCK/output wire CAPSLOCK/" ElectronULA.v
sed -i "s/inout wire COUT/output wire COUT/" ElectronULA.v
sed -i "s/inout wire CSYNCB/output wire CSYNCB/" ElectronULA.v
sed -i "s/inout wire DO/output wire DO/" ElectronULA.v
sed -i "s/inout wire HSB/output wire HSB/" ElectronULA.v
sed -i "s/inout wire VSB/output wire VSB/" ElectronULA.v
sed -i "s/inout wire IRQB/output wire IRQB/" ElectronULA.v
sed -i "s/inout wire POEB/output wire POEB/" ElectronULA.v
sed -i "s/inout wire ROM0B/output wire ROM0B/" ElectronULA.v
sed -i "s/inout wire VA/output wire VA/" ElectronULA.v
sed -i "s/inout wire RED/output wire RED/" ElectronULA.v
sed -i "s/inout wire GREEN/output wire GREEN/" ElectronULA.v
sed -i "s/inout wire BLUE/output wire BLUE/" ElectronULA.v
sed -i "s/inout wire RASB/output wire RASB/" ElectronULA.v
sed -i "s/inout wire CASB/output wire CASB/" ElectronULA.v
sed -i "s/inout wire RWEB/output wire RWEB/" ElectronULA.v
sed -i "s/inout wire RA/output wire RA/" ElectronULA.v
sed -i "s/inout wire ORAM/output wire ORAM/" ElectronULA.v


sed -i "s/inout/input/" ElectronULA.v
iverilog ElectronULA_tb.v ElectronULA.v primitives.v dram.v
./a.out
gtkwave dump.vcd  signals.gtkw
