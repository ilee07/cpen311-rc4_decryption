module init_memory_tb;

    reg clk, reset, start;
    wire wren, done;
    wire [7:0] addr, write_data;

    Init_Memory DUT(.clk(clk), .reset(reset), .addr(addr), .write_data(write_data),
    .wren(wren), .done(done), .start(start));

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
        #600;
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
