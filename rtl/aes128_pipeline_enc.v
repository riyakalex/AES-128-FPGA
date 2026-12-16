
module aes128_pipeline_enc (
    input wire clk,
    input wire rst,

    input wire [127:0] plaintext_in,
    input wire [127:0] key,
    input wire valid_in,

    output wire [127:0] ciphertext_out,
    output wire valid_out
);

    // Generate round keys
    wire [1407:0] rk;

    key_expansion ke (
        .key_in(key),
        .round_keys_flat(rk)
    );

    wire [127:0] k [0:10];

    genvar g;

    generate
        for (g = 0; g <= 10; g = g + 1)
        begin : gen_keys
            assign k[g] = rk[1407-128*g -: 128];
        end
    endgenerate

    // Pipeline storage
    reg [127:0] state_reg [0:10];
    reg [10:0] valid_reg;

    // Combinational round outputs
    wire [127:0] sb [1:10];
    wire [127:0] sr [1:10];
    wire [127:0] mc [1:9];
    wire [127:0] round_out [1:10];

    // Rounds 1-9
    genvar r;

    generate
        for (r = 1; r <= 9; r = r + 1)
        begin : gen_rounds

            subbytes u_sb (
                .state_in(state_reg[r-1]),
                .state_out(sb[r])
            );

            shiftrows u_sr (
                .state_in(sb[r]),
                .state_out(sr[r])
            );

            mixcolumns u_mc (
                .state_in(sr[r]),
                .state_out(mc[r])
            );

            addroundkey u_ark (
                .state_in(mc[r]),
                .round_key(k[r]),
                .state_out(round_out[r])
            );

        end
    endgenerate

    // Final round
    subbytes sb10 (
        .state_in(state_reg[9]),
        .state_out(sb[10])
    );

    shiftrows sr10 (
        .state_in(sb[10]),
        .state_out(sr[10])
    );

    addroundkey ark10 (
        .state_in(sr[10]),
        .round_key(k[10]),
        .state_out(round_out[10])
    );

    // Sequential pipeline logic
    integer i;

    always @(posedge clk or posedge rst) begin

        if (rst) begin

            for (i = 0; i <= 10; i = i + 1)
                state_reg[i] <= 128'b0;

            valid_reg <= 11'b0;

        end else begin

            // Initial AddRoundKey
            state_reg[0] <= plaintext_in ^ k[0];
            valid_reg[0] <= valid_in;

            // Advance all pipeline stages
            for (i = 1; i <= 10; i = i + 1) begin

                state_reg[i] <= round_out[i];
                valid_reg[i] <= valid_reg[i-1];

            end

        end
    end

    assign ciphertext_out = state_reg[10];
    assign valid_out = valid_reg[10];

endmodule
