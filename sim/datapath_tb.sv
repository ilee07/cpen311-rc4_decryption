module datapath_tb;
    reg clk, reset;
    reg [4:0] encrypted_data;
    reg [7:0] s_mem_out;
    reg [23:0] secret_key;

    wire s_wren, decrypted_wren;
    wire [4:0] encrypted_addr, decrypted_addr, decrypted_data;
    wire [7:0] s_address, s_mem_in;

    Datapath DUT(clk, reset, encrypted_data, s_mem_out, secret_key, s_wren, decrypted_wren,encrypted_addr, decrypted_addr, decrypted_data,s_address, s_mem_in);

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
        encrypted_data = 5'd12;
        secret_key = 24'h249;
        s_mem_out = 8'd0;
        #4400;
        $stop;
    end
endmodule