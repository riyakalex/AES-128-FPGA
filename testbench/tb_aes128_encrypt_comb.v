
`timescale 1ns / 1ps

module tb_aes128_encrypt_comb;

    reg [127:0] plaintext;
    reg [127:0] key;
    wire [127:0] ciphertext;

    aes128_encrypt_comb dut (
        .plaintext(plaintext),
        .key(key),
        .ciphertext(ciphertext)
    );

    initial begin

        plaintext = 128'h00112233445566778899aabbccddeeff;
        key = 128'h000102030405060708090a0b0c0d0e0f;

        #10;

        $display("Plaintext  = %h", plaintext);
        $display("Key        = %h", key);
        $display("Ciphertext = %h", ciphertext);

        if (ciphertext ===
            128'h69c4e0d86a7b0430d8cdb78070b4c55a)
            $display("AES-128 ENCRYPTION TEST PASSED");
        else
            $display("AES-128 ENCRYPTION TEST FAILED");

        $finish;

    end

endmodule
