vlib work
vmap work work
vlog fulladder.v adder_subtractor.v arithmetic_logic.v logic_u.v logic_unit.v shifter.v mux8.v alu.v op_A.v op_B.v decoder.v mux.v top.v top_tb.v -work work
vsim -c work.top_tb
run -all
quit
