vlib work
vlog priority_encoder_8to3_tb.v
vsim -voptargs="+acc" work.tb
add wave -r *
run -all
