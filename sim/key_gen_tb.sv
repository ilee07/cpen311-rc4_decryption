module key_gen_tb;
    reg clk, reset, done_datapath, decrypted_wren;
    reg [7:0] decrypted_data;

    wire [23:0] secret_key;
    wire start_datapath, msg_found, search_done;

    Key_Generator DUT(clk, reset, done_datapath, decrypted_wren, decrypted_data, secret_key, startdatapath, msg_found, search_done);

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
        decrypted_data = 8'd97;
        decrypted_wren = 1'b1;
        @(posedge clk);
        decrypted_wren = 1'b0;
        #5;

        @(posedge clk);
        decrypted_data = 8'd96;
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
        decrypted_data = 8'd98;
        decrypted_wren = 1'b1;
        @(posedge clk);
        decrypted_wren = 1'b0;
        #5;

        @(posedge clk);
        done_datapath = 1'b1;
        @(posedge clk);
        done_datapath = 1'b0;

        #100;
        $stop;
    end
endmodule
