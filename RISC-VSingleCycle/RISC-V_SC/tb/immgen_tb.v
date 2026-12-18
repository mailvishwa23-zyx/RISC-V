
`timescale 1ns/1ps

module tb_immgen;

reg [31:0] instr;
wire [31:0] immout;

reg [11:0] i_imm, s_imm;
reg [12:0] b_imm;
reg [19:0] u_imm;
reg [20:0] j_imm;

integer errors = 0;
integer test_number = 1;

// DUT
immgen dut (
    .instr(instr),
    .immout(immout)
);

// Test task
task check;
    input [31:0] test_instr;
    input [31:0] expected;

    begin
        instr = test_instr;
        #1;

        if (immout !== expected) begin
            $display("FAIL Test %0d: Expected=%h, Got=%h",
                     test_number, expected, immout);
            errors = errors + 1;
        end
        else begin
            $display("PASS Test %0d: immout=%h",
                     test_number, immout);
        end

        test_number = test_number + 1;
    end
endtask

initial begin

    instr = 32'b0;

    // 1. I-type positive
    i_imm = 12'h123;
    check({i_imm, 5'd2, 3'b000, 5'd1, 7'b0010011},
          32'h00000123);

    // 2. I-type negative
    i_imm = 12'hFFD;
    check({i_imm, 5'd2, 3'b000, 5'd1, 7'b0000011},
          32'hFFFFFFFD);

    // 3. JALR positive
    i_imm = 12'h7FF;
    check({i_imm, 5'd2, 3'b000, 5'd1, 7'b1100111},
          32'h000007FF);

    // 4. S-type positive
    s_imm = 12'h345;
    check({s_imm[11:5], 5'd2, 5'd1, 3'b000,
           s_imm[4:0], 7'b0100011},
          32'h00000345);

    // 5. S-type negative
    s_imm = 12'hF80;
    check({s_imm[11:5], 5'd2, 5'd1, 3'b000,
           s_imm[4:0], 7'b0100011},
          32'hFFFFFF80);

    // 6. B-type positive
    b_imm = 13'h012A;
    check({b_imm[12], b_imm[10:5], 5'd2, 5'd1,
           3'b000, b_imm[4:1], b_imm[11], 7'b1100011},
          32'h0000012A);

    // 7. B-type negative
    b_imm = 13'h1E00;
    check({b_imm[12], b_imm[10:5], 5'd2, 5'd1,
           3'b000, b_imm[4:1], b_imm[11], 7'b1100011},
          32'hFFFFFE00);

    // 8. U-type LUI
    u_imm = 20'hABCDE;
    check({u_imm, 5'd1, 7'b0110111},
          32'hABCDE000);

    // 9. U-type AUIPC
    u_imm = 20'h80001;
    check({u_imm, 5'd1, 7'b0010111},
          32'h80001000);

    // 10. J-type positive
    j_imm = 21'h000ABC;
    check({j_imm[20], j_imm[10:1], j_imm[11],
           j_imm[19:12], 5'd1, 7'b1101111},
          32'h00000ABC);

    // 11. J-type negative
    j_imm = 21'h1FF800;
    check({j_imm[20], j_imm[10:1], j_imm[11],
           j_imm[19:12], 5'd1, 7'b1101111},
          32'hFFFFF800);

    // 12. Default case
    check(32'hFFFFFFFF, 32'h00000000);

    // Summary
    $display("---------------------------");

    if (errors == 0)
        $display("ALL TESTS PASSED!");
    else
        $display("%0d TESTS FAILED!", errors);

    $finish;

end

endmodule
