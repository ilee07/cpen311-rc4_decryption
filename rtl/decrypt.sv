module Decrypt (
    input logic clk, reset, start, 
    input logic [7:0] encrypted_data, s_read_data,

    output logic done, s_wren, decrypted_wren,
    output logic [4:0] encrypted_addr, decrypted_addr,
    output logic [7:0] s_addr, s_write_data, decrypted_data
);
                             // 6543_210
    parameter idle         = 7'b0000_000;
    parameter wait_data_i  = 7'b0001_000;
    parameter read_si      = 7'b0010_000;
    parameter wait_data_j  = 7'b0011_000;
    parameter read_sj      = 7'b0100_000;
    parameter swap_1       = 7'b0101_010;
    parameter swap_2       = 7'b0110_010;
    parameter wait_data_f  = 7'b0111_000;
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
            if (start && (state == finished)) begin
                state <= idle;
                i <= 8'b0;
                j <= 8'b0;
                k <= 5'b0;
                s_i <= 8'b0;
                s_j <= 8'b0;
                f <= 8'b0;
            end else
                case (state)
                    idle:           if (start) begin 
                                        state <= wait_data_i;
                                        i <= i + 1;
                                        s_addr <= i + 1;
                                    end

                    wait_data_i:    state <= read_si;

                    read_si:        begin
                                        state <= wait_data_j;
                                        s_i <= s_read_data;
                                        j <= j + s_read_data;
                                        s_addr <= j + s_read_data;
                                    end         

                    wait_data_j:    state <= read_sj;  

                    read_sj:        begin
                                        state <= swap_1;
                                        s_j <= s_read_data;
                                        s_write_data <= s_i;
                                    end 

                    swap_1:         begin
                                        state <= swap_2;
                                        s_addr <= i;
                                        s_write_data <= s_j;
                                    end 

                    swap_2:         begin
                                        state <= wait_data_f;
                                        s_addr <= s_i + s_j;
                                        encrypted_addr <= k;
                                    end

                    wait_data_f:    state <= read_f;

                    read_f:         begin
                                        state <= xor_write;
                                        f <= s_read_data; // probably optimized away since its never used oops
                                        decrypted_data <= s_read_data ^ encrypted_data;
                                        decrypted_addr <= k;
                                    end

                    xor_write:      begin
                                        state <= increment_k;
                                        k <= k + 1; // could increment this in read_f and remove this state but im too lazy to change it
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
