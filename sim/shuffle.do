onerror {resume}
radix define decrypt_states {
    "7'b0000_000" "idle",
    "7'b0001_000" "wait_data_i",
    "7'b0010_000" "read_si",
    "7'b0011_000" "wait_data_j",
    "7'b0100_000" "read_sj",
    "7'b0101_010" "swap_1",
    "7'b0110_010" "swap_2",
    "7'b0111_000" "wait_data_f",
    "7'b1000_000" "read_f",
    "7'b1001_100" "xor_write",
    "7'b1010_000" "increment_k",
    "7'b1011_001" "finished",
    -default binary
}
radix define shuffle_states {
    "5'b000_00" "idle",
    "5'b001_00" "wait_data_i",
    "5'b010_00" "read_data_i",
    "5'b011_00" "wait_data_j",
    "5'b100_00" "read_data_j",
    "5'b101_01" "swap_1",
    "5'b110_01" "swap_2",
    "5'b111_10" "finished",
    -default binary
}
radix define datapath_states {
    "5'b000_00" "idle",
    "5'b001_10" "init_mem",
    "5'b010_00" "wait_init_mem",
    "5'b011_00" "shuffle_mem",
    "5'b100_00" "wait_shuffle",
    "5'b101_00" "decrypt_mem",
    "5'b110_00" "wait_decrypt",
    "5'b111_01" "done_state",
    -default binary
}
quietly WaveActivateNextPane {} 0
add wave -noupdate /datapath_tb/DUT/clk
add wave -noupdate -radix hexadecimal /datapath_tb/DUT/secret_key
add wave -noupdate /datapath_tb/DUT/s_wren
add wave -noupdate /datapath_tb/DUT/decrypted_wren
add wave -noupdate /datapath_tb/DUT/start
add wave -noupdate /datapath_tb/DUT/done
add wave -noupdate /datapath_tb/DUT/start_init
add wave -noupdate /datapath_tb/DUT/start_shuffle
add wave -noupdate /datapath_tb/DUT/start_decrypt
add wave -noupdate /datapath_tb/DUT/done_init
add wave -noupdate /datapath_tb/DUT/done_shuffle
add wave -noupdate /datapath_tb/DUT/done_decrypt
add wave -noupdate -radix datapath_states /datapath_tb/DUT/state
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {4820 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 127
configure wave -valuecolwidth 38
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
WaveRestoreZoom {4814 ps} {4852 ps}
