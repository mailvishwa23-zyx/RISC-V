`timescale 1ns/1ps
module tb_linkedlist;

    `include "tb/common.svh"

    initial begin
        start_test("programs/linkedlist.hex", 31);
        wait_for_halt(32'h0000_0078);

        $display("\n--- RV32I Linked List Traversal ---");
        check_reg(5'd5,  32'd0);
        check_reg(5'd7,  32'h0000_0214);
        check_reg(5'd10, 32'd45);
        check_reg(5'd11, 32'd5);
        check_reg(5'd12, 32'h0000_0120);

        check_mem(32'h104, 32'h140);
        check_mem(32'h144, 32'h110);
        check_mem(32'h114, 32'h180);
        check_mem(32'h184, 32'h120);
        check_mem(32'h124, 32'h000);

        check_mem(32'h200,  32'd17);
        check_mem(32'h204, -32'd4);
        check_mem(32'h208,  32'd23);
        check_mem(32'h20C,  32'd0);
        check_mem(32'h210,  32'd9);

        finish_test;
    end

endmodule
