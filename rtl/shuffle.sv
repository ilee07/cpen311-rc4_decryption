module Shuffle (clk, reset, addr, read_data, write_data, wren, secret_key, start, done);
    parameter idle          = 5'b000_00;
    parameter read_data_i   = 5'b001_00;
    parameter calculate     = 5'b010_00;
    parameter read_data_j   = 5'b011_00;
    parameter swap_1        = 5'b100_01; 
    parameter swap_2        = 5'b101_01;
    parameter finished      = 5'b110_10;

    input logic clk, reset, start;
    input logic [7:0] read_data;
    input logic [23:0] secret_key;
    output logic done, wren;
    output logic [7:0] addr, write_data;

    logic [4:0] state = idle;
    logic [7:0] secret_key_byte, s_i, s_j, i, j;

    assign wren = state[0];
    assign done = state[1];
    assign secret_key_byte = (secret_key >> (8 * (2 - (i % 3)))) & 8'hFF; 

    always_ff @(posedge clk, posedge reset) begin
        if (reset) begin
            state <= idle;
            addr <= 8'b0;
            write_data <= 8'b0;
            s_i <= 8'b0;
            s_j <= 8'b0;
            i <= 8'b0;
            j <= 8'b0;
        end else begin
            case (state)
                idle:           begin
                                    if (start) state <= read_data_i;
                                    addr <= i;
                                end

                read_data_i:    begin
                                    state <= calculate;
                                    s_i <= read_data;
                                end

                calculate:      begin
                                    state <= read_data_j;
                                    j <= j + read_data + secret_key_byte;
                                    addr <= j + read_data + secret_key_byte;
                                end

                read_data_j:    begin
                                    state <= swap_1;
                                    s_j <= read_data;
                                    write_data <= s_i;
                                end            
                        
                swap_1:         begin         
                                    state <= swap_2;
                                    addr <= i;
                                    write_data <= s_j;
                                end

                swap_2:         if (i == 8'hFF) begin
                                    state <= finished;
                                end else begin
                                    state <= idle;
                                    i <= i + 1;
                                end

                finished:       state <= finished;

                default:        state <= idle;
            endcase
        end
    end
endmodule