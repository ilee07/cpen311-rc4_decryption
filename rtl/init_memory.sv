module Init_Memory(clk, reset, addr, write_data, wren, done, start);
    input logic clk, reset, start;
    output logic wren, done;
    output logic [7:0] addr, write_data;

    logic [7:0] counter;

    always_ff @(posedge clk, posedge reset) begin
        if (reset) begin
            counter <= 8'b0;
            addr <= 8'b0;
            write_data <= 8'b0;
            wren <= 1'b0;
            done <= 1'b0;
        end else begin
            if (start) begin
                counter     <= 8'd0;
                addr        <= 8'd0;
                write_data  <= 8'd0;
                wren        <= 1'b0;
                done        <= 1'b0;
            end else if (!done) begin
                addr <= counter;
                write_data <= counter;
                wren <= 1'b1;
                 
                if (counter == 8'hFF) begin
                    done <= 1'b1;
                end else begin
                    counter <= counter + 1;
                end
            end else begin
                wren <= 1'b0;
            end
        end
    end
endmodule
