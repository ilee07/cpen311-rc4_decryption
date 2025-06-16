onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /init_memory_tb/DUT/clk
add wave -noupdate /init_memory_tb/DUT/reset
add wave -noupdate /init_memory_tb/DUT/start
add wave -noupdate /init_memory_tb/DUT/wren
add wave -noupdate /init_memory_tb/DUT/done
add wave -noupdate -radix unsigned /init_memory_tb/DUT/addr
add wave -noupdate -radix unsigned /init_memory_tb/DUT/write_data
add wave -noupdate -radix unsigned /init_memory_tb/DUT/counter
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ms
update
WaveRestoreZoom {0 ps} {40 ps}
