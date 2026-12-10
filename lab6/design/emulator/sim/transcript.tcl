#create work library
vlib work

source compile.do


#launch simulation
vsim -c work.tb_emulator

#run time from, to
run 50ms

#quit modelsim
quit -f

