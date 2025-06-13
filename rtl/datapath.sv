module Datapath (clk, reset, secret_key, address, mem_in, mem_out, wren);
    input logic clk, reset;
    input logic [23:0] secret_key;
    output logic wren;
    output logic [7:0] address, mem_in, mem_out;

    parameter init_mem = 3'b000;
    parameter wait_init_mem = 3'b001;
    parameter shuffle_mem = 3'b010;
    parameter wait_shuffle = 3'b011;
    parameter decrypt_mem = 3'b100;
    parameter wait_decrypt = 3'b101;
    
    logic start_shuffle, done_init, done_shuffle, wren_init, wren_shuffle;
    logic [2:0] state;

    Init_Memory init_memory_inst(
        .clk(clk),
        .reset(reset),
        .addr(address),
        .write_data(mem_in),
        .wren(wren_init),
        .done(done_init)
    );

    Shuffle shuffle_inst(
        .clk(clk),
        .reset(reset),
        .addr(address),
        .read_data(mem_out),
        .write_data(mem_in),
        .wren(wren_shuffle),
        .secret_key(secret_key),
        .start(start_shuffle),
        .done(done_shuffle)
    );

    always_ff @(posedge clk) begin        
        case (state) 
            init_mem:       wren <= wren_init;
            wait_init_mem:       wren <= wren_init;
            shuffle_mem:    wren <= wren_shuffle;
            wait_shuffle:   wren <= wren_shuffle;
            default:        wren <= wren_init;
        endcase
    end

    always_ff @(posedge clk, posedge reset) begin
        if (reset) begin
            state <= init_mem;
            start_shuffle <= 1'b0;
        end else begin
            case (state)
                init_mem:       state <= wait_init_mem;

                wait_init_mem:  if (done_init) state <= shuffle_mem;

                shuffle_mem:    begin
                                    state <= wait_shuffle;
                                    start_shuffle <= 1'b1;
                                end

                wait_shuffle:   if (done_shuffle) begin
                                    state <= decrypt_mem;
                                    start_shuffle <= 1'b0;    
                                end          

                decrypt_mem:    begin
                                    state <= wait_decrypt;
                                end

            endcase
        end
    end



endmodule