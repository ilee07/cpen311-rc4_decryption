module Decrypt (
    input logic clk, reset, start, 
    input logic [4:0] encrypted_data,
    input logic [7:0] s_read_data,

    output logic done, s_wren, decrypted_wren,
    output logic [4:0] encrypted_addr, decrypted_addr, decrypted_data,
    output logic [7:0] s_addr, s_write_data
);
                             // 6543_210
    parameter idle         = 7'b0000_000;
    parameter increment_i  = 7'b0001_000;
    parameter read_si      = 7'b0010_000;
    parameter increment_j  = 7'b0011_000;
    parameter read_sj      = 7'b0100_000;
    parameter swap_i       = 7'b0101_010;
    parameter swap_j       = 7'b0110_010;
    parameter send_f_addr  = 7'b0111_000;
    parameter read_f       = 7'b1000_000;
    parameter xor_write    = 7'b1001_100;
    parameter increment_k  = 7'b1010_000;
    parameter finished     = 7'b1011_001;
    
    logic [6:0] state;
    logic [7:0] i = 8'b0, j = 8'b0, s_i, s_j, f;
    logic [4:0] k;

    assign done = state[0];
    assign s_wren = state[1];
    assign decrypted_wren = state[2];

    always_ff @(posedge clk, posedge reset) begin
        if (reset) begin
            state <= idle;
            i <= 8'b0;
            j <= 8'b0;
            k <= 5'b0;
            s_i <= 8'b0;
            s_j <= 8'b0;
            f <= 8'b0;
        end else begin
            case (state)
                idle:           if (start) begin 
                                    state <= increment_i;
                                    i <= i + 1;
                                end

                increment_i:    begin
                                    state <= read_si;
                                    s_addr <= i;
                                end

                read_si:        begin
                                    state <= increment_j;
                                    s_i <= s_read_data;
                                end         

                increment_j:    begin
                                    state <= read_sj;
                                    j <= j + s_i;
                                    s_addr <= j + s_i;
                                end    

                read_sj:        begin
                                    state <= swap_i;
                                    s_j <= s_read_data;
                                end 

                swap_i:         begin
                                    state <= swap_j;
                                    s_write_data <= s_i;
                                    s_addr <= j;
                                    // wren <= 1'b1 in state encoding
                                end 

                swap_j:         begin
                                    state <= send_f_addr;
                                    s_write_data <= s_j;
                                    s_addr <= i;
                                end

                send_f_addr:    begin
                                    state <= read_f;
                                    s_addr <= s_i + s_j;
                                end 

                read_f:         begin
                                    state <= xor_write;
                                    f <= s_read_data;
                                    encrypted_addr <= k;
                                end

                xor_write:      begin
                                    state <= increment_k;
                                    decrypted_data <= f ^ encrypted_data;
                                    decrypted_addr <= k;
                                    k <= k + 1;
                                end

                increment_k:    begin
                                    if (k == 5'd32) state <= finished;
                                    else state <= idle;
                                end

                finished:       state <= finished;

                default:        state <= idle;

            endcase
        end
    end

endmodule
