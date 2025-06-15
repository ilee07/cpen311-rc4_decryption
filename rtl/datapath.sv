module Datapath (
    input logic clk, reset, 
    input logic [7:0] encrypted_data, s_mem_out,
    input logic [23:0] secret_key,

    output logic s_wren, decrypted_wren,
    output logic [4:0] encrypted_addr, decrypted_addr,
    output logic [7:0] s_address, s_mem_in, decrypted_data,

    // task3 signals
    input logic start,
    output logic done
);

    parameter idle = 4'b000_0;
    parameter init_mem = 4'b001_0;
    parameter wait_init_mem = 4'b010_0;
    parameter shuffle_mem = 4'b011_0;
    parameter wait_shuffle = 4'b100_0;
    parameter decrypt_mem = 4'b101_0;
    parameter wait_decrypt = 4'b110_0;
    parameter done_state = 4'b111_1;

    assign done = state[0];

    // start-finish protocol signals
    logic start_init, start_shuffle, start_decrypt, done_init, done_shuffle, done_decrypt;
    logic [3:0] state;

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
        .done(done_init),
        .start(start_init)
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
            state <= idle;
            start_shuffle <= 1'b0;
            start_decrypt <= 1'b0;
        end else begin
            case (state)
                idle:           if (start) state <= init_mem;

                init_mem:       begin
                                    state <= wait_init_mem;
                                    start_init <= 1'b1;
                                end

                wait_init_mem:  begin
                                    start_init <= 1'b0;
                                    if (done_init) state <= shuffle_mem;
                                end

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
                                    start_decrypt <= 1'b1;
                                end

                wait_decrypt:   if (done_decrypt) begin
                                    state <= done_state;
                                    start_decrypt <= 1'b0;
                                end

                done_state:     state <= idle;

                default:        state <= idle;

            endcase
        end
    end



endmodule
