module Key_Generator #(
    parameter START_KEY = 0,
    parameter END_KEY = 22'H3FFFFF
) (
    input logic clk, reset,
    input logic done_datapath, decrypted_wren,
    input logic [7:0] decrypted_data,
    output logic [23:0] secret_key,
    output logic start_datapath, msg_found, search_done
);
    parameter idle  = 6'b000_000;
    parameter start = 6'b001_100;
    parameter wait_datapath  = 6'b010_000;
    parameter check = 6'b011_000;
    parameter found = 6'b100_010;
    parameter finish = 6'b101_001;

    logic [5:0] state;
    logic data_invalid, msg_ok;
    logic [21:0] key_count;

    assign data_invalid = !(decrypted_data == 8'd32 || (decrypted_data >= 8'd97 && decrypted_data <= 8'd122));

    assign secret_key = {2'b00, key_count};
    assign start_datapath = state[2];
    assign msg_found = state[1];
    assign search_done = state[0];

    always_ff @(posedge clk, posedge reset) begin
        if (reset) begin
            state <= idle;
            key_count <= START_KEY;
            msg_ok <= 1'b1;
        end else begin
            if (decrypted_wren && data_invalid) msg_ok <= 1'b0;

            case (state)
                idle:       state <= start;

                start:      begin
                                state <= wait_datapath;
                                msg_ok <= 1'b1;
                            end

                wait_datapath:       if (done_datapath) state <= check;

                check:      if (msg_ok)
                                state <= found;
                            else if (key_count == END_KEY)
                                state <= finish;
                            else begin
                                key_count <= key_count + 1;
                                msg_ok <= 1'b1;
                                state <= idle;
                            end

                found:      state <= found;

                finish:     state <= finish;

                default:    state <= idle;
            endcase
        end
    end
endmodule
