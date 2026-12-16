
`timescale 1ns / 1ps

module tb_aes128_pipeline_enc;

    reg clk;
    reg rst;
    reg [127:0] plaintext_in;
    reg [127:0] key;
    reg valid_in;

    wire [127:0] ciphertext_out;
    wire valid_out;

    aes128_pipeline_enc dut (
        .clk(clk),
        .rst(rst),
        .plaintext_in(plaintext_in),
        .key(key),
        .valid_in(valid_in),
        .ciphertext_out(ciphertext_out),
        .valid_out(valid_out)
    );

    // 100 MHz simulation clock
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin

        rst = 1;
        valid_in = 0;
        plaintext_in = 0;
        key = 128'h000102030405060708090a0b0c0d0e0f;

        @(negedge clk);
        rst = 0;

        // Input block A
        plaintext_in =
            128'h00112233445566778899aabbccddeeff;
        valid_in = 1;

        @(negedge clk);

        // Input block B
        plaintext_in = 128'h0;

        @(negedge clk);
        valid_in = 0;

        // Wait for pipeline output
        repeat (9) @(negedge clk);

        $display("Block A = %h", ciphertext_out);

        if (valid_out === 1'b1 &&
            ciphertext_out ===
            128'h69c4e0d86a7b0430d8cdb78070b4c55a)
            $display("BLOCK A PASSED");
        else
            $display("BLOCK A FAILED");

        // Next ciphertext must arrive one cycle later
        @(negedge clk);

        $display("Block B = %h", ciphertext_out);

        if (valid_out === 1'b1 &&
            ciphertext_out ===
            128'hc6a13b37878f5b826f4f8162a1c8d879)
            $display("BLOCK B PASSED");
        else
            $display("BLOCK B FAILED");

        @(negedge clk);

        if (valid_out === 1'b0)
            $display("VALID SIGNAL TEST PASSED");
        else
            $display("VALID SIGNAL TEST FAILED");

        $finish;

    end

endmodule
