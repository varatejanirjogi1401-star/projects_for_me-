.PHONY: sim lint synth
sim: ; iverilog -g2012 -o sim/sim.vvp -s ha_tb src/ha.v src/ha_tb.v && vvp sim/sim.vvp
lint: ; verilator --lint-only src/ha.v src/ha_top.v --top-module ha_top
synth: ; yosys -p "read_verilog src/ha.v src/ha_top.v; hierarchy -top ha_top; synth_xilinx -top ha_top -blif netlist/ha.blif; write_json netlist/ha.json; write_verilog netlist/ha_netlist.v"
