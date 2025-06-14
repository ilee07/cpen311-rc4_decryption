module shuffle_tb;

    reg clk, reset, start;
    reg [7:0] read_data;
    reg [23:0] secret_key;
    wire done, wren;
    wire [7:0] addr, write_data;

    Shuffle DUT(clk, reset, addr, read_data, write_data, wren, secret_key, start, done);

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
        secret_key = 24'h249;
        read_data = 8'd17;
        
        #3100;
        start = 1'b0;
        $stop;
        
    end
    
endmodule