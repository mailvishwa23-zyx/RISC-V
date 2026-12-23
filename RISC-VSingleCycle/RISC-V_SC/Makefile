.PHONY: sim wave

sim:
	iverilog -g2012 -o sim/sim.vpp rtl/*.sv tb/tb_top2.sv
	vvp sim/sim.vpp

wave: sim
	gtkwave sim/dump.vcd &