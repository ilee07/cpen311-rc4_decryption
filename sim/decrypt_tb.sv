module decrypt_tb;

    reg clk, reset, start;
    reg [4:0] encrypted_data;
    reg [7:0] s_read_data;

    wire done, s_wren, decrypted_wren;
    wire [4:0] encrypted_addr, decrypted_addr, decrypted_data;
    wire [7:0] s_addr, s_write_data;

    Decrypt DUT(clk, reset, start, encrypted_data,s_read_data, done, s_wren, decrypted_wren, encrypted_addr, decrypted_addr, decrypted_data, s_addr, s_write_data);

    initial forever begin
        clk = 1'b0;
        #1;
        clk = 1'b1;
        #1;
    end

    initial begin
        reset = 1'b1;
        #2;
        reset = 1'b0;
        start = 1'b1;
        encrypted_data = 5'd17;
        s_read_data = 8'd123;
        #720;
        start = 1'b0;
        $stop;
    end

endmodule