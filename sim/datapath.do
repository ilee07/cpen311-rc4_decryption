onerror {resume}
radix define state_radix {
    "3'b000" "init_mem",
    "3'b001" "wait_init_mem",
    "3'b010" "shuffle_mem",
    "3'b011" "wait_shuffle",
    "3'b100" "decrypt_mem",
    "3'b101" "wait_decrypt",
    "3'b110" "done",
    -default default
}
radix define test {
    "5'b00100" "hello",
    -default default
}
quietly WaveActivateNextPane {} 0
add wave -noupdate /datapath_tb/clk
add wave -noupdate /datapath_tb/reset
add wave -noupdate /datapath_tb/encrypted_data
add wave -noupdate /datapath_tb/secret_key
add wave -noupdate /datapath_tb/s_wren
add wave -noupdate /datapath_tb/decrypted_wren
add wave -noupdate /datapath_tb/encrypted_addr
add wave -noupdate /datapath_tb/decrypted_addr
add wave -noupdate /datapath_tb/decrypted_data
add wave -noupdate /datapath_tb/s_address
add wave -noupdate /datapath_tb/s_mem_in
add wave -noupdate /datapath_tb/s_mem_out
add wave -noupdate -radix state_radix /datapath_tb/DUT/state
add wave -noupdate /datapath_tb/DUT/start_shuffle
add wave -noupdate /datapath_tb/DUT/start_decrypt
add wave -noupdate /datapath_tb/DUT/done_init
add wave -noupdate /datapath_tb/DUT/done_shuffle
add wave -noupdate /datapath_tb/DUT/done_decrypt
add wave -noupdate /datapath_tb/DUT/s_address_init
add wave -noupdate /datapath_tb/DUT/s_mem_in_init
add wave -noupdate /datapath_tb/DUT/s_wren_init
add wave -noupdate /datapath_tb/DUT/s_address_shuffle
add wave -noupdate /datapath_tb/DUT/s_mem_in_shuffle
add wave -noupdate /datapath_tb/DUT/s_wren_shuffle
add wave -noupdate /datapath_tb/DUT/s_address_decrypt
add wave -noupdate /datapath_tb/DUT/s_mem_in_decrypt
add wave -noupdate /datapath_tb/DUT/s_wren_decrypt
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {522 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 248
configure wave -valuecolwidth 100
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
WaveRestoreZoom {509 ps} {537 ps}
