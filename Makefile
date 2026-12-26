.PHONY: test clean

test:
	iverilog -o sim rtl/counter.v tb/tb_counter.v && vvp sim
	iverilog -o sim rtl/alu.v tb/tb_alu.v && vvp sim
	iverilog -o sim rtl/regfile.v tb/tb_regfile.v && vvp sim
	iverilog -o sim rtl/immgen.v tb/tb_immgen.v && vvp sim
	iverilog -o sim rtl/pc.v tb/tb_pc.v && vvp sim
	iverilog -o sim rtl/imem.v tb/tb_imem.v && vvp sim
	iverilog -o sim rtl/dmem.v tb/tb_dmem.v && vvp sim
	iverilog -o sim rtl/load.v tb/tb_load.v && vvp sim
	iverilog -o sim rtl/branch.v tb/tb_branch.v && vvp sim
	iverilog -Wall -o sim rtl/cpu.v rtl/control.v rtl/pc.v rtl/imem.v rtl/regfile.v rtl/immgen.v rtl/alu.v rtl/dmem.v rtl/load.v rtl/branch.v tb/tb_cpu.v && vvp sim
	iverilog -Wall -o sim rtl/cpu.v rtl/control.v rtl/pc.v rtl/imem.v rtl/regfile.v rtl/immgen.v rtl/alu.v rtl/dmem.v rtl/load.v rtl/branch.v tb/tb_loop.v && vvp sim
	iverilog -Wall -o sim rtl/*.v tb/tb_jump.v && vvp sim

clean:
	rm -f *.vcd sim