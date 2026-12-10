onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /tb_emulator/RST
add wave -noupdate /tb_emulator/CLK_FPGA
add wave -noupdate /tb_emulator/RST
add wave -noupdate /tb_emulator/START
add wave -noupdate /tb_emulator/READ_WRITE_FILE/PHASE
add wave -noupdate /tb_emulator/SEND_DATA_DEL
add wave -noupdate /tb_emulator/SEND_DATA
add wave -noupdate /tb_emulator/READ_WRITE_FILE/COUNT
add wave -noupdate /tb_emulator/DUT/QPE_CTRL/QPE_CONTROL_IN_COMPLETED
add wave -noupdate -color Navy /tb_emulator/DUT/QPE_CTRL/QPE_CONTROL_IN_GATE_COMP
add wave -noupdate -color {Medium Orchid} /tb_emulator/DUT/QPE_CTRL/QPE_CONTROL_OUT_SAVE_QUBIT_NUMB
add wave -noupdate /tb_emulator/DUT/QPE_CTRL/QPE_CONTROL_OUT_SAMPLE_INSTR
add wave -noupdate /tb_emulator/DUT/QPE_CTRL/QPE_CONTROL_OUT_SAMPLE_SIN_COS
add wave -noupdate /tb_emulator/DUT/QPE_CTRL/QPE_CONTROL_OUT_SAVE_SIN_COS
add wave -noupdate /tb_emulator/DUT/QPE_CTRL/QPE_CONTROL_OUT_EN_QEP_DONE
add wave -noupdate -color Coral -radix hexadecimal -childformat {{/tb_emulator/DUT/FROM_FETCH_INSTR(11) -radix hexadecimal} {/tb_emulator/DUT/FROM_FETCH_INSTR(10) -radix hexadecimal} {/tb_emulator/DUT/FROM_FETCH_INSTR(9) -radix hexadecimal} {/tb_emulator/DUT/FROM_FETCH_INSTR(8) -radix hexadecimal} {/tb_emulator/DUT/FROM_FETCH_INSTR(7) -radix hexadecimal} {/tb_emulator/DUT/FROM_FETCH_INSTR(6) -radix hexadecimal} {/tb_emulator/DUT/FROM_FETCH_INSTR(5) -radix hexadecimal} {/tb_emulator/DUT/FROM_FETCH_INSTR(4) -radix hexadecimal} {/tb_emulator/DUT/FROM_FETCH_INSTR(3) -radix hexadecimal} {/tb_emulator/DUT/FROM_FETCH_INSTR(2) -radix hexadecimal} {/tb_emulator/DUT/FROM_FETCH_INSTR(1) -radix hexadecimal} {/tb_emulator/DUT/FROM_FETCH_INSTR(0) -radix hexadecimal}} -subitemconfig {/tb_emulator/DUT/FROM_FETCH_INSTR(11) {-color Coral -height 15 -radix hexadecimal} /tb_emulator/DUT/FROM_FETCH_INSTR(10) {-color Coral -height 15 -radix hexadecimal} /tb_emulator/DUT/FROM_FETCH_INSTR(9) {-color Coral -height 15 -radix hexadecimal} /tb_emulator/DUT/FROM_FETCH_INSTR(8) {-color Coral -height 15 -radix hexadecimal} /tb_emulator/DUT/FROM_FETCH_INSTR(7) {-color Coral -height 15 -radix hexadecimal} /tb_emulator/DUT/FROM_FETCH_INSTR(6) {-color Coral -height 15 -radix hexadecimal} /tb_emulator/DUT/FROM_FETCH_INSTR(5) {-color Coral -height 15 -radix hexadecimal} /tb_emulator/DUT/FROM_FETCH_INSTR(4) {-color Coral -height 15 -radix hexadecimal} /tb_emulator/DUT/FROM_FETCH_INSTR(3) {-color Coral -height 15 -radix hexadecimal} /tb_emulator/DUT/FROM_FETCH_INSTR(2) {-color Coral -height 15 -radix hexadecimal} /tb_emulator/DUT/FROM_FETCH_INSTR(1) {-color Coral -height 15 -radix hexadecimal} /tb_emulator/DUT/FROM_FETCH_INSTR(0) {-color Coral -height 15 -radix hexadecimal}} /tb_emulator/DUT/FROM_FETCH_INSTR
add wave -noupdate -radix hexadecimal /tb_emulator/INTERFACE
add wave -noupdate -color Magenta /tb_emulator/DUT/QPE_CTRL/CURRENT_STATE
add wave -noupdate -color Turquoise /tb_emulator/TO_MCU
add wave -noupdate -color Orange /tb_emulator/FROM_MCU
add wave -noupdate /tb_emulator/DUT/QEP_UNIT/QEP_N_3_W_0_S_0_IN_QTGT
add wave -noupdate /tb_emulator/DUT/QEP_UNIT/QEP_N_3_W_0_S_0_IN_CTRL_MASK
add wave -noupdate /tb_emulator/DUT/QEP_UNIT/QEP_N_3_W_0_S_0_IN_OPCODE
add wave -noupdate -color Gold -radix hexadecimal /tb_emulator/DUT/QEP_UNIT/STATE_REG_0/REG_OUT_DATA
add wave -noupdate -color Gold -radix hexadecimal /tb_emulator/DUT/QEP_UNIT/STATE_REG_1/REG_OUT_DATA
add wave -noupdate -color Gold -radix hexadecimal /tb_emulator/DUT/QEP_UNIT/STATE_REG_2/REG_OUT_DATA
add wave -noupdate -color Gold -radix hexadecimal /tb_emulator/DUT/QEP_UNIT/STATE_REG_3/REG_OUT_DATA
add wave -noupdate -color Gold -radix hexadecimal /tb_emulator/DUT/QEP_UNIT/STATE_REG_4/REG_OUT_DATA
add wave -noupdate -color Gold -radix hexadecimal /tb_emulator/DUT/QEP_UNIT/STATE_REG_5/REG_OUT_DATA
add wave -noupdate -color Gold -radix hexadecimal /tb_emulator/DUT/QEP_UNIT/STATE_REG_6/REG_OUT_DATA
add wave -noupdate -color Gold -radix hexadecimal /tb_emulator/DUT/QEP_UNIT/STATE_REG_7/REG_OUT_DATA
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {1274594 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 665
configure wave -valuecolwidth 75
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {8388608 ps}
