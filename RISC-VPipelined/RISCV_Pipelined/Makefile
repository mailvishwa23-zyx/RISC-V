SHELL := cmd.exe
.SHELLFLAGS := /D /C

TEST ?= top2
TESTS := top top2 fibonacci hazards linkedlist bubblesort
RTL := $(wildcard rtl/*.sv)

.PHONY: sim wave test clean $(TESTS)
.NOTPARALLEL:

sim: $(TEST)

test: $(TESTS)

$(TESTS): | sim/
	iverilog -g2012 -s tb_$@ -o sim/sim.vpp $(RTL) tb/tb_$@.sv
	vvp sim/sim.vpp

sim/:
	@if not exist "sim" mkdir "sim"

wave: sim
	@start "" gtkwave.exe "sim\dump.vcd"

clean:
	@if exist "sim\sim.vpp" del /Q "sim\sim.vpp"
	@if exist "sim\dump.vcd" del /Q "sim\dump.vcd"
	@if exist "sim\rtl.f" del /Q "sim\rtl.f"
