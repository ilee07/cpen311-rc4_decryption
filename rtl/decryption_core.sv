`default_nettype none
module Decryption_Core (clk, reset_n, secret_key_input);
    input logic clk, reset_n;
    input logic [9:0] secret_key_input;
    
    logic reset, s_wren, decrypted_wren;
    logic [4:0] encrypted_addr, decrypted_addr;
    logic [7:0] s_address, data, qout, encrypted_data, decrypted_data;
    logic [23:0] secret_key;

    assign reset = ~reset_n;
    assign secret_key = {{14{1'b0}}, secret_key_input};

    Datapath datapath(
        .clk(clk),
        .reset(reset),
        .encrypted_data(encrypted_data),
        .secret_key(secret_key),
        .s_wren(s_wren),
        .decrypted_wren(decrypted_wren),
        .encrypted_addr(encrypted_addr),
        .decrypted_addr(decrypted_addr),
        .decrypted_data(decrypted_data),
        .s_address(s_address),
        .s_mem_in(data),
        .s_mem_out(qout)
    );

    s_memory s_memory(
        .address(s_address),
        .clock(clk),
        .data(data),
        .wren(s_wren),
        .q(qout)
    );

    encrypted_memory encrypted_memory(
        .address(encrypted_addr),
        .clock(clk),
        .q(encrypted_data)
    );

    decrypted_memory decrypted_memory(
        .address(decrypted_addr),
        .clock(clk),
        .data(decrypted_data),
        .wren(decrypted_wren),
        .q()
    );


endmodule