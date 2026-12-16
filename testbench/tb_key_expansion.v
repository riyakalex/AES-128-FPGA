
`timescale 1ns / 1ps

module tb_key_expansion;

    reg [127:0] key_in;
    wire [1407:0] round_keys_flat;

    integer r;

    key_expansion dut (
        .key_in(key_in),
        .round_keys_flat(round_keys_flat)
    );

    localparam [1407:0] EXPECTED = {
        128'h000102030405060708090a0b0c0d0e0f,
        128'hd6aa74fdd2af72fadaa678f1d6ab76fe,
        128'hb692cf0b643dbdf1be9bc5006830b3fe,
        128'hb6ff744ed2c2c9bf6c590cbf0469bf41,
        128'h47f7f7bc95353e03f96c32bcfd058dfd,
        128'h3caaa3e8a99f9deb50f3af57adf622aa,
        128'h5e390f7df7a69296a7553dc10aa31f6b,
        128'h14f9701ae35fe28c440adf4d4ea9c026,
        128'h47438735a41c65b9e016baf4aebf7ad2,
        128'h549932d1f08557681093ed9cbe2c974e,
        128'h13111d7fe3944a17f307a78b4d2b30c5
    };

    initial begin

        key_in = 128'h000102030405060708090a0b0c0d0e0f;

        #10;

        for (r = 0; r < 11; r = r + 1)
            $display("K%0d = %h", r,
                round_keys_flat[1407-128*r -: 128]);

        if (round_keys_flat === EXPECTED)
            $display("KEY EXPANSION TEST PASSED");
        else
            $display("KEY EXPANSION TEST FAILED");

        $finish;

    end

endmodule
