module Datapath (
    input logic clk, reset, 
    input logic [4:0] encrypted_data,
    input logic [7:0] s_mem_out,
    input logic [23:0] secret_key,

    output logic s_wren, decrypted_wren,
    output logic [4:0] encrypted_addr, decrypted_addr, decrypted_data,
    output logic [7:0] s_address, s_mem_in
);

    parameter init_mem = 3'b000;
    parameter wait_init_mem = 3'b001;
    parameter shuffle_mem = 3'b010;
    parameter wait_shuffle = 3'b011;
    parameter decrypt_mem = 3'b100;
    parameter wait_decrypt = 3'b101;
    parameter done = 3'b110;

    // start-finish protocol signals
    logic start_shuffle, start_decrypt, done_init, done_shuffle, done_decrypt;
    logic [2:0] state;

    // init signals
    logic [7:0] s_address_init;
    logic [7:0] s_mem_in_init;
    logic       s_wren_init;

    // shuffle signals
    logic [7:0] s_address_shuffle;
    logic [7:0] s_mem_in_shuffle;
    logic       s_wren_shuffle;

    // decrypt signals
    logic [7:0] s_address_decrypt;
    logic [7:0] s_mem_in_decrypt;
    logic       s_wren_decrypt;

    Init_Memory init_memory_inst(
        .clk(clk),
        .reset(reset),
        .addr(s_address_init),
        .write_data(s_mem_in_init),
        .wren(s_wren_init),
        .done(done_init)
    );

    Shuffle shuffle_inst(
        .clk(clk),
        .reset(reset),
        .addr(s_address_shuffle),
        .read_data(s_mem_out),
        .write_data(s_mem_in_shuffle),
        .wren(s_wren_shuffle),
        .secret_key(secret_key),
        .start(start_shuffle),
        .done(done_shuffle)
    );

    Decrypt decrypt_inst(
        .clk(clk),
        .reset(reset),
        .start(start_decrypt),
        .encrypted_data(encrypted_data),
        .s_read_data(s_mem_out),
        .done(done_decrypt),
        .s_wren(s_wren_decrypt),
        .decrypted_wren(decrypted_wren),
        .encrypted_addr(encrypted_addr),
        .decrypted_addr(decrypted_addr),
        .decrypted_data(decrypted_data),
        .s_addr(s_address_decrypt),
        .s_write_data(s_mem_in_decrypt)
    );

    always_comb begin
        case (state)
            init_mem, wait_init_mem:    begin
                                            s_wren <= s_wren_init;
                                            s_address <= s_address_init;
                                            s_mem_in <= s_mem_in_init;
                                        end

            shuffle_mem, wait_shuffle:  begin
                                            s_wren <= s_wren_shuffle;
                                            s_address <= s_address_shuffle;
                                            s_mem_in <= s_mem_in_shuffle;
                                        end

            decrypt_mem, wait_decrypt:  begin
                                            s_wren <= s_wren_decrypt;
                                            s_address <= s_address_decrypt;
                                            s_mem_in <= s_mem_in_decrypt;
                                        end

            default:                    begin
                                            s_wren <= s_wren_init;
                                            s_address <= s_address_init;
                                            s_mem_in <= s_mem_in_init;
                                        end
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
                                    state <= done;
                                    start_shuffle <= 1'b0;    
                                end          

                decrypt_mem:    begin
                                    state <= wait_decrypt;
                                    start_decrypt <= 1'b1;
                                end

                wait_decrypt:   if (done_decrypt) begin
                                    state <= done;
                                    start_decrypt <= 1'b0;
                                end

                done:           state <= done;

                default:        state <= init_mem;

            endcase
        end
    end



endmodule
