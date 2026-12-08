vlib work

vcom -2008 mux2to1_structural.vhd
vcom -2008 mux41_structural.vhd
vcom -2008 mux41_behavioral.vhd
vcom -2008 tb_mux41.vhd


vsim -t 10ps work.tb_mux41 -voptargs=+acc
add wave *
run 80 ns
wave zoom full

