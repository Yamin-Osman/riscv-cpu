sim: rtl/counter.v tb/tb_counter.v
	iverilog -o sim rtl/counter.v tb/tb_counter.v

test: sim
	vvp sim

clean:
	rm -f *.vcd sim