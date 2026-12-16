
module key_expansion (
    input wire [127:0] key_in,
    output wire [1407:0] round_keys_flat
);

    // Round constants
    function automatic [7:0] rcon_lookup;
        input [3:0] r;
        begin
            case (r)
                4'd1:  rcon_lookup = 8'h01;
                4'd2:  rcon_lookup = 8'h02;
                4'd3:  rcon_lookup = 8'h04;
                4'd4:  rcon_lookup = 8'h08;
                4'd5:  rcon_lookup = 8'h10;
                4'd6:  rcon_lookup = 8'h20;
                4'd7:  rcon_lookup = 8'h40;
                4'd8:  rcon_lookup = 8'h80;
                4'd9:  rcon_lookup = 8'h1b;
                4'd10: rcon_lookup = 8'h36;
                default: rcon_lookup = 8'h00;
            endcase
        end
    endfunction

    // 44 words, each 32 bits
    wire [31:0] W [0:43];

    assign W[0] = key_in[127:96];
    assign W[1] = key_in[95:64];
    assign W[2] = key_in[63:32];
    assign W[3] = key_in[31:0];

    genvar i;

    generate
        for (i = 4; i < 44; i = i + 1)
        begin : gen_words

            if (i % 4 == 0)
            begin : special_word

                // RotWord
                wire [31:0] rotated;

                assign rotated =
                    {W[i-1][23:0], W[i-1][31:24]};

                // SubWord: reuse SubBytes
                wire [127:0] substituted;

                subbytes u_subword (
                    .state_in({rotated, 96'b0}),
                    .state_out(substituted)
                );

                // Apply round constant
                wire [31:0] temp;

                assign temp = substituted[127:96] ^
                              {rcon_lookup(i/4), 24'h0};

                assign W[i] = W[i-4] ^ temp;

            end else begin : normal_word

                assign W[i] = W[i-4] ^ W[i-1];

            end
        end
    endgenerate

    // Combine words into 11 round keys
    genvar r;

    generate
        for (r = 0; r < 11; r = r + 1)
        begin : gen_keys

            assign round_keys_flat[1407-128*r -: 128] =
                {W[4*r], W[4*r+1], W[4*r+2], W[4*r+3]};

        end
    endgenerate

endmodule
