`timescale 1ns/1ps
module tb_hazards;

    `include "tb/common.svh"

    integer false_stalls = 0;
    integer jalr_stalls = 0;
    integer add_stalls = 0;
    integer store_stalls = 0;
    integer branch_stalls = 0;

    always @(posedge clk) begin
        if (rst && u1.lwstall) begin
            case (u1.pcD)
                32'h0C: false_stalls = false_stalls + 1;
                32'h14: jalr_stalls = jalr_stalls + 1;
                32'h28: add_stalls = add_stalls + 1;
                32'h30: store_stalls = store_stalls + 1;
                32'h38: branch_stalls = branch_stalls + 1;
            endcase
        end
    end

    initial begin
        start_test("programs/hazards.hex", 18);
        wait_for_halt(32'h0000_0044);

        $display("\n--- RV32I Forwarding, Stalls and Flushes ---");
        check_count("False ADDI stalls", false_stalls, 0);
        check_count("Load to JALR stalls", jalr_stalls, 1);
        check_count("Load to ADD stalls", add_stalls, 1);
        check_count("Load to store stalls", store_stalls, 1);
        check_count("Load to branch stalls", branch_stalls, 1);
        check_count("Total stalls", stalls, 4);

        check_reg(5'd2,  32'h0000_0018);
        check_reg(5'd3,  32'd0);
        check_reg(5'd4,  32'd37);
        check_reg(5'd5,  32'd32);
        check_reg(5'd6,  32'd5);
        check_reg(5'd8,  32'd69);
        check_reg(5'd10, 32'd32);
        check_mem(32'h10, 32'd32);
        check_mem(32'h14, 32'd32);

        finish_test;
    end

endmodule
