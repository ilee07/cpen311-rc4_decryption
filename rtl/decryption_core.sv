`default_nettype none
module Decryption_Core #(
    parameter NUM_CORES = 1,
    parameter CORE_ID = 0
) (
    input logic clk, reset_n,
    output logic msg_found,
    output logic search_done,
    output logic [23:0] current_key
);
    localparam integer KEYSPACE_SIZE = 23'h400000;
    localparam integer KEYS_PER_CORE = KEYSPACE_SIZE / NUM_CORES;
    localparam integer START_KEY = CORE_ID * KEYS_PER_CORE;
    localparam integer END_KEY = START_KEY + KEYS_PER_CORE - 1;

    logic reset, s_wren, decrypted_wren;
    logic start_datapath, done_datapath; // task3 wires
    logic [4:0] encrypted_addr, decrypted_addr;
    logic [7:0] s_address, data, qout, encrypted_data, decrypted_data;
    logic [23:0] secret_key; /* synthesis keep */

    assign reset = ~reset_n;
    assign current_key = secret_key;

    Datapath datapath(
        .clk(clk),
        .reset(reset),
        .encrypted_data(encrypted_data),
        .secret_key(secret_key),
        .s_wren(s_wren),
        .decrypted_wren(decrypted_wren),
        .encrypted_addr(encrypted_addr),
        .decrypted_addr(decrypted_addr),
        .decrypted_data(decrypted_data),
        .s_address(s_address),
        .s_mem_in(data),
        .s_mem_out(qout),

        // task 3
        .start(start_datapath),
        .done(done_datapath)
    );

    Key_Generator #(.START_KEY(START_KEY), .END_KEY(END_KEY)) key_gen_inst(
        .clk(clk),
        .reset(reset),
        .done_datapath(done_datapath),                // datapth done
        .secret_key(secret_key),    // generated key
        .start_datapath(start_datapath),     // trigger datapath to start
        .msg_found(msg_found),      // valid msg found
        .search_done(search_done),  // all keys tested
        .decrypted_wren(decrypted_wren),
        .decrypted_data(decrypted_data)
    );

    s_memory s_memory(
        .address(s_address),
        .clock(clk),
        .data(data),
        .wren(s_wren),
        .q(qout)
    );

    encrypted_memory encrypted_memory(
        .address(encrypted_addr),
        .clock(clk),
        .q(encrypted_data)
    );

    decrypted_memory decrypted_memory(
        .address(decrypted_addr),
        .clock(clk),
        .data(decrypted_data),
        .wren(decrypted_wren),
        .q()
    );


endmodule
