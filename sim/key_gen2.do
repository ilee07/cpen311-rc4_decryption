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
radix define key_gen_states {
    "6'b000_000" "idle",
    "6'b001_100" "start",
    "6'b010_000" "wait_datapath",
    "6'b011_000" "check",
    "6'b100_011" "found",
    "6'b101_001" "finish",
    -default binary
}
quietly WaveActivateNextPane {} 0
add wave -noupdate /key_gen_tb2/DUT/clk
add wave -noupdate /key_gen_tb2/DUT/reset
add wave -noupdate /key_gen_tb2/DUT/done_datapath
add wave -noupdate /key_gen_tb2/DUT/decrypted_wren
add wave -noupdate -radix unsigned /key_gen_tb2/DUT/decrypted_data
add wave -noupdate -radix unsigned /key_gen_tb2/DUT/secret_key
add wave -noupdate /key_gen_tb2/DUT/start_datapath
add wave -noupdate /key_gen_tb2/DUT/msg_found
add wave -noupdate /key_gen_tb2/DUT/search_done
add wave -noupdate /key_gen_tb2/DUT/data_invalid
add wave -noupdate /key_gen_tb2/DUT/msg_ok
add wave -noupdate -radix key_gen_states /key_gen_tb2/DUT/state
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {53 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 131
configure wave -valuecolwidth 40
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
WaveRestoreZoom {0 ps} {54 ps}
