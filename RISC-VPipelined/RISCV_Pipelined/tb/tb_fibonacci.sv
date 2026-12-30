`timescale 1ns/1ps
module tb_fibonacci;

    `include "tb/common.svh"

    integer term;
    integer previous = 0;
    integer current = 1;
    integer following;

    initial begin
        start_test("programs/Fibonacci.hex", 7);
        $display("\n--- RV32I Fibonacci Sequence ---");

        for (term = 1; term <= 12; term = term + 1) begin
            @(negedge clk);
            while (!(u1.regWriteW === 1'b1 && u1.rdW === 5'd11))
                @(negedge clk);
            #1;
            $display("Time=%0t | PC=0x%08h | F(%0d) = %0d",
                     $time, u1.pc_plus4W - 4, term, regs[11]);
            check_reg(5'd11, current);
            following = previous + current;
            previous = current;
            current = following;
        end

        finish_test;
    end

endmodule
