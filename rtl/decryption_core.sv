`default_nettype none
module Decryption_Core (clk, reset_n, secret_key_input);
    input logic clk, reset_n;
    input logic [9:0] secret_key_input;
    
    logic reset, wren;
    logic [7:0] address, data, qout;
    logic [23:0] secret_key;

    assign reset = ~reset_n;
    assign secret_key = {{14{1'b0}}, secret_key_input};

    Datapath datapath(
        .clk(clk),
        .reset(reset),
        .secret_key(secret_key),
        .address(address),
        .mem_in(data),
        .mem_out(qout),
        .wren(wren)
    );

    s_memory s_memory(
        .address(address),
        .clock(clk),
        .data(data),
        .wren(wren),
        .q(qout)
    );


endmodule