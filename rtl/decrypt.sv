module decrypt (
    input logic clk, reset, start,

    output logic done
);
                            // 7654_3210
localparam IDLE         = 0000_0000_0000;
localparam INIT         = 0001_0000_0000;
localparam READ_ENC     = 0010_
localparam INCREMENT_I  = 0011_
localparam READ_SI      = 0100_
localparam INCREMENT_J  = 0101_
localparam READ_SJ      = 0110_
localparam SWAP_I       = 0111_
localparam SWAP_J       = 1000_
localparam CALCULATE    = 1001_
localparam READ_F       = 1010_
localparam XOR_WRITE    = 1011_
localparam INCREMENT_K  = 1100_
localparam DONE         = 1101_0000_0001;

logic [11:0] state;

assign done = state[0]

always_ff @(posedge clk, posedge reset) begin
    if (reset) begin

    end else begin
        case (state):


    end
end

endmodule
