vlib work
vcom -2008 mux2to1_behavioural.vhd
vcom -2008 nmux41_structural.vhd
vcom -2008 tb_nmux41.vhd


vsim -t 10ps work.tb_nmux41 -voptargs=+acc
add wave *
run 40 ns
wave zoom full

