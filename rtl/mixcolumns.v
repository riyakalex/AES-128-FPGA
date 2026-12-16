
module mixcolumns (
    input wire [127:0] state_in,
    output wire [127:0] state_out
);

    // GF multiplication by 2
    function automatic [7:0] gmul2;
        input [7:0] a;
        begin
            gmul2 = a[7] ?
                ({a[6:0], 1'b0} ^ 8'h1b) :
                {a[6:0], 1'b0};
        end
    endfunction

    // GF multiplication by 3
    function automatic [7:0] gmul3;
        input [7:0] a;
        begin
            gmul3 = gmul2(a) ^ a;
        end
    endfunction

    genvar c;

    generate
        for (c = 0; c < 4; c = c + 1)
        begin : gen_mix

            wire [7:0] b0 = state_in[127-8*(4*c+0) -: 8];
            wire [7:0] b1 = state_in[127-8*(4*c+1) -: 8];
            wire [7:0] b2 = state_in[127-8*(4*c+2) -: 8];
            wire [7:0] b3 = state_in[127-8*(4*c+3) -: 8];

            assign state_out[127-8*(4*c+0) -: 8] =
                gmul2(b0) ^ gmul3(b1) ^ b2 ^ b3;

            assign state_out[127-8*(4*c+1) -: 8] =
                b0 ^ gmul2(b1) ^ gmul3(b2) ^ b3;

            assign state_out[127-8*(4*c+2) -: 8] =
                b0 ^ b1 ^ gmul2(b2) ^ gmul3(b3);

            assign state_out[127-8*(4*c+3) -: 8] =
                gmul3(b0) ^ b1 ^ b2 ^ gmul2(b3);

        end
    endgenerate

endmodule
