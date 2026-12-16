
module subbytes (
    input wire [127:0] state_in,
    output wire [127:0] state_out
);

    localparam [2047:0] SBOX = {
        128'h637c777bf26b6fc53001672bfed7ab76,
        128'hca82c97dfa5947f0add4a2af9ca472c0,
        128'hb7fd9326363ff7cc34a5e5f171d83115,
        128'h04c723c31896059a071280e2eb27b275,
        128'h09832c1a1b6e5aa0523bd6b329e32f84,
        128'h53d100ed20fcb15b6acbbe394a4c58cf,
        128'hd0efaafb434d338545f9027f503c9fa8,
        128'h51a3408f929d38f5bcb6da2110fff3d2,
        128'hcd0c13ec5f974417c4a77e3d645d1973,
        128'h60814fdc222a908846eeb814de5e0bdb,
        128'he0323a0a4906245cc2d3ac629195e479,
        128'he7c8376d8dd54ea96c56f4ea657aae08,
        128'hba78252e1ca6b4c6e8dd741f4bbd8b8a,
        128'h703eb5664803f60e613557b986c11d9e,
        128'he1f8981169d98e949b1e87e9ce5528df,
        128'h8ca1890dbfe6426841992d0fb054bb16
    };

    function automatic [7:0] sbox_lookup;
        input [7:0] a;
        begin
            sbox_lookup = SBOX[2047-8*a -: 8];
        end
    endfunction

    genvar i;

    generate
        for (i = 0; i < 16; i = i + 1) begin : gen_sub
            assign state_out[127-8*i -: 8] =
                sbox_lookup(state_in[127-8*i -: 8]);
        end
    endgenerate

endmodule
