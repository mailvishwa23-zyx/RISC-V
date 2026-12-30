`timescale 1ns/1ps
module tb_top2;

    `include "tb/common.svh"

    initial begin
        start_test("programs/instructiontest2.hex", 33);
        wait_for_halt(32'h0000_005C);

        $display("\n--- RV32I Arithmetic, Branches and Stack Call ---");
        check_reg(5'd0,  32'h0000_0000);
        check_reg(5'd1,  32'h0000_005C);
        check_reg(5'd2,  32'h0000_0100);
        check_reg(5'd3,  32'h0000_1004);
        check_reg(5'd6,  32'h0000_0007);
        check_reg(5'd7,  32'hFFFF_FFFF);
        check_reg(5'd8,  32'h0000_0007);
        check_reg(5'd9,  32'h0000_0038);
        check_reg(5'd10, 32'h0000_0001);
        check_reg(5'd11, 32'h0000_0000);
        check_reg(5'd12, 32'hFFFF_FFFF);
        check_reg(5'd13, 32'h1FFF_FFFF);
        check_reg(5'd14, 32'h0000_0008);
        check_reg(5'd15, 32'h0000_001E);

        finish_test;
    end

endmodule
