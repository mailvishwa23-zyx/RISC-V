`timescale 1ns/1ps
module tb_bubblesort;

    `include "tb/common.svh"

    initial begin
        start_test("programs/bubblesort.hex", 37);
        wait_for_halt(32'h0000_0090);

        $display("\n--- RV32I Signed Bubble Sort ---");
        check_reg(5'd3,  32'd0);
        check_reg(5'd10, 32'd45);
        check_reg(5'd11, 32'd20);

        check_mem(32'h100, -32'd17);
        check_mem(32'h104, -32'd5);
        check_mem(32'h108, -32'd1);
        check_mem(32'h10C,  32'd0);
        check_mem(32'h110,  32'd3);
        check_mem(32'h114,  32'd8);
        check_mem(32'h118,  32'd8);
        check_mem(32'h11C,  32'd23);
        check_mem(32'h120,  32'd42);
        check_mem(32'h124,  32'd99);

        finish_test;
    end

endmodule
