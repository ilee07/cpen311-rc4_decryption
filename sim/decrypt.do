onerror {resume}
radix define state_radix {
    "7'b0000000" "idle",
    "7'b0001000" "increment_i",
    "7'b0010000" "read_si",
    "7'b0011000" "increment_j",
    "7'b0100000" "read_sj",
    "7'b0101010" "swap_i",
    "7'b0110010" "swap_j",
    "7'b0111000" "send_f_addr",
    "7'b1000000" "read_f",
    "7'b1001100" "xor_write",
    "7'b1010000" "increment_k",
    "7'b1011001" "finished",
    -default default
}
radix define test {
    "5'b00100" "hello",
    -default default
}
quietly WaveActivateNextPane {} 0
add wave -noupdate /decrypt_tb/clk
add wave -noupdate /decrypt_tb/reset
add wave -noupdate /decrypt_tb/start
add wave -noupdate /decrypt_tb/done
add wave -noupdate -radix state_radix /decrypt_tb/DUT/state
add wave -noupdate -radix unsigned /decrypt_tb/encrypted_data
add wave -noupdate -radix unsigned /decrypt_tb/s_read_data
add wave -noupdate /decrypt_tb/s_wren
add wave -noupdate /decrypt_tb/decrypted_wren
add wave -noupdate -radix unsigned /decrypt_tb/encrypted_addr
add wave -noupdate -radix unsigned /decrypt_tb/decrypted_addr
add wave -noupdate /decrypt_tb/decrypted_data
add wave -noupdate -radix unsigned /decrypt_tb/s_addr
add wave -noupdate /decrypt_tb/s_write_data
add wave -noupdate -radix unsigned /decrypt_tb/DUT/i
add wave -noupdate -radix unsigned /decrypt_tb/DUT/j
add wave -noupdate -radix unsigned /decrypt_tb/DUT/s_i
add wave -noupdate -radix unsigned /decrypt_tb/DUT/s_j
add wave -noupdate -radix unsigned /decrypt_tb/DUT/f
add wave -noupdate -radix unsigned /decrypt_tb/DUT/k
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {649 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 206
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
WaveRestoreZoom {0 ps} {24 ps}
