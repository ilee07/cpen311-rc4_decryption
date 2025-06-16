module datapath_tb;
    reg clk, reset;
    reg [7:0] encrypted_data, s_mem_out;
    reg [23:0] secret_key;

    wire s_wren, decrypted_wren;
    wire [4:0] encrypted_addr, decrypted_addr;
    wire [7:0] s_address, s_mem_in, decrypted_data;

    reg start;
    wire done;

    Datapath DUT(clk, reset, encrypted_data, s_mem_out, secret_key, s_wren, decrypted_wren ,encrypted_addr, decrypted_addr, s_address, s_mem_in, decrypted_data, start, done);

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
        secret_key = 24'h0;
        s_mem_out = 8'd0;
        #5000;
        @(posedge clk);
        secret_key = 24'h1;
        start = 1'b1;
        @(posedge clk);
        start = 1'b0;
        #1000;
        $stop;
    end

    initial begin
        start = 1'b0;
        @(negedge reset);
        @(posedge clk);
        start = 1'b1;
        @(posedge clk);
        start = 1'b0;
    end
endmodule
