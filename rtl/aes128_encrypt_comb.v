
module aes128_encrypt_comb (
    input wire [127:0] plaintext,
    input wire [127:0] key,
    output wire [127:0] ciphertext
);

    // Generate all round keys
    wire [1407:0] rk;

    key_expansion ke (
        .key_in(key),
        .round_keys_flat(rk)
    );

    // Separate the 11 round keys
    wire [127:0] k [0:10];

    genvar g;

    generate
        for (g = 0; g < 11; g = g + 1)
        begin : gen_keys
            assign k[g] = rk[1407-128*g -: 128];
        end
    endgenerate

    // Intermediate states
    wire [127:0] s  [0:10];
    wire [127:0] sb [1:10];
    wire [127:0] sr [1:10];
    wire [127:0] mc [1:9];

    // Initial AddRoundKey
    addroundkey ark0 (
        .state_in(plaintext),
        .round_key(k[0]),
        .state_out(s[0])
    );

    // Rounds 1 to 9
    genvar r;

    generate
        for (r = 1; r <= 9; r = r + 1)
        begin : gen_rounds

            subbytes u_sb (
                .state_in(s[r-1]),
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
                .state_out(s[r])
            );

        end
    endgenerate

    // Final round: no MixColumns
    subbytes sb10 (
        .state_in(s[9]),
        .state_out(sb[10])
    );

    shiftrows sr10 (
        .state_in(sb[10]),
        .state_out(sr[10])
    );

    addroundkey ark10 (
        .state_in(sr[10]),
        .round_key(k[10]),
        .state_out(s[10])
    );

    assign ciphertext = s[10];

endmodule
