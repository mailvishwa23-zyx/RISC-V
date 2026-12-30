`timescale 1ns/1ps
module tb_top;

    `include "tb/common.svh"

    initial begin
        start_test("programs/instructiontest.hex", 18);
        wait_for_halt(32'h0000_0044);

        $display("\n--- RV32I Memory, Shifts and Branches ---");
        check_reg(5'd1,  32'h1234_5678);
        check_reg(5'd2,  32'hFFFF_FFFF);
        check_reg(5'd3,  32'h1234_FF78);
        check_reg(5'd4,  32'hFFFF_FFFF);
        check_reg(5'd5,  32'h0000_00FF);
        check_reg(5'd6,  32'h0000_5678);
        check_reg(5'd7,  32'h0000_FF78);
        check_reg(5'd8,  32'hFFFF_FFFF);
        check_reg(5'd9,  32'h0FFF_FFFF);
        check_reg(5'd10, 32'h0000_0001);

        finish_test;
    end

endmodule
