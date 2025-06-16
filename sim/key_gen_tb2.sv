module key_gen_tb2;
    reg clk, reset, done_datapath, decrypted_wren;
    reg [7:0] decrypted_data;

    wire [23:0] secret_key;
    wire start_datapath, msg_found, search_done;

    Key_Generator #(0,2)DUT(clk, reset, done_datapath, decrypted_wren, decrypted_data, secret_key, startdatapath, msg_found, search_done);

    initial forever begin
        clk = 1'b0;
        #1;
        clk = 1'b1;
        #1;
    end

    initial begin
        reset = 1'b1;
        done_datapath = 1'b0;
        decrypted_wren = 1'b0;
        decrypted_data = 1'b0;
        #2;
        reset = 1'b0;
        #5;

        @(posedge clk);
        decrypted_data = 8'd10;
        decrypted_wren = 1'b1;
        @(posedge clk);
        decrypted_wren = 1'b0;
        #5;

        @(posedge clk)
        done_datapath = 1'b1;
        @(posedge clk)
        done_datapath = 1'b0;

        #5;

        @(posedge clk);
        decrypted_data = 8'd30;
        decrypted_wren = 1'b1;
        @(posedge clk);
        decrypted_wren = 1'b0;
        #5;

        @(posedge clk);
        done_datapath = 1'b1;
        @(posedge clk);
        done_datapath = 1'b0;
        #5;

        @(posedge clk);
        decrypted_data = 8'd50;
        decrypted_wren = 1'b1;
        @(posedge clk);
        decrypted_wren = 1'b0;
        #5;

        @(posedge clk);
        done_datapath = 1'b1;
        @(posedge clk);
        done_datapath = 1'b0;

        #20;
        $stop;
    end
endmodule
