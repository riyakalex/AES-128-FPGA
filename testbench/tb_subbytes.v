
`timescale 1ns / 1ps

module tb_subbytes;

    reg [127:0] state_in;
    wire [127:0] state_out;

    subbytes dut (
        .state_in(state_in),
        .state_out(state_out)
    );

    initial begin

        state_in = 128'h00102030405060708090a0b0c0d0e0f0;

        #10;

        $display("Result = %h", state_out);

        if (state_out === 128'h63cab7040953d051cd60e0e7ba70e18c)
            $display("SUBBYTES TEST PASSED");
        else
            $display("SUBBYTES TEST FAILED");

        $finish;

    end

endmodule
