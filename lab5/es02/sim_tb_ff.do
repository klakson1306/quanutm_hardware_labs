vlib work

vcom -2008 flipflop.vhd
vcom -2008 tb_ff.vhd

vsim -t 10ps work.tb_ff  -voptargs=+acc
add wave *
run 80 ns
wave zoom full

