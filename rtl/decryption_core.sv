module Decryption_Core (clk, reset_n);
    input logic clk, reset_n;
    
    logic reset;

    assign reset = ~reset_n;

    Datapath datapath(
        .clk(clk),
        .reset(reset),
        .address(address),
        .write_data(data),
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