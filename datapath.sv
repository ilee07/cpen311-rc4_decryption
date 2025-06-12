module Datapath (clk, reset, secret_key, address, mem_in, mem_out, wren);
    input logic clk, reset;
    input logic [23:0] secret_key;
    output logic wren;
    output logic [7:0] address, mem_in, mem_out;

    logic start_shuffle, done_init, done_shuffle;
    logic [:0] state;

    Init_Memory init_memory_inst(
        .clk(clk),
        .reset(reset),
        .addr(address),
        .write_data(mem_in),
        .wren(wren),
        .done(done_init)
    );

    Shuffle shuffle_inst(
        .clk(clk),
        .reset(reset),
        .addr(address),
        .read_data(mem_out),
        .write_data(mem_in),
        .wren(wren),
        .secret_key(secret_key),
        .start(start_shuffle),
        .done(done_shuffle)
    );

    always_ff @(posedge clk, posedge reset) begin
        if (reset) begin
            
        end else begin
            case (state)
                
            endcase
        end
    end



endmodule