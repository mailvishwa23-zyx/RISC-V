`timescale 1ns/1ps
module tb_riscvsc;

    reg clk = 1'b0;
    reg rst = 1'b0;

    // Shadow copy of registers x0..x31 captured from top-level writeback signals
    reg [31:0] regs [0:31];
    integer i;
    integer errors = 0;

    top u1 (.clk(clk), .rst(rst));

    always #5 clk = ~clk;

    // Capture register writes on every rising clock edge
    always @(posedge clk) begin
        if (!rst) begin
            for (i = 0; i < 32; i = i + 1)
                regs[i] <= 32'b0;
        end else if (u1.regWrite && u1.rd != 5'd0) begin
            regs[u1.rd] <= u1.Writedata;
        end
    end

    task check_reg;
        input [4:0]  r;
        input [31:0] expected;
        begin
            if (regs[r] === expected) begin
                $display("PASS | x%-2d = 0x%08h", r, regs[r]);
            end else begin
                $display("FAIL | x%-2d = 0x%08h (expected 0x%08h)", r, regs[r], expected);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        $dumpfile("sim/dump.vcd");
        $dumpvars(0, tb_riscvsc);

        $readmemh("programs/instructiontest.hex", u1.instruction_memory.memory);

        rst = 1'b0;
        #20;
        rst = 1'b1;

        for (i = 0; i < 40; i = i + 1) begin
            @(posedge clk);
            if (u1.addr == 32'h0000_0044) i = 40;
        end
        #1;

        $display("\n--- RV32I Memory / Shift / Branch Test ---");
        check_reg(5'd1,  32'h1234_5678); // LUI + ORI
        check_reg(5'd2,  32'hFFFF_FFFF); // ADDI -1
        check_reg(5'd3,  32'h1234_FF78); // SW + SB(byte 1) + LW
        check_reg(5'd4,  32'hFFFF_FFFF); // LB  (sign-extended)
        check_reg(5'd5,  32'h0000_00FF); // LBU (zero-extended)
        check_reg(5'd6,  32'h0000_5678); // SH(upper half) + LH
        check_reg(5'd7,  32'h0000_FF78); // LHU (zero-extended)
        check_reg(5'd8,  32'hFFFF_FFFF); // SRAI
        check_reg(5'd9,  32'h0FFF_FFFF); // SRLI
        check_reg(5'd10, 32'h0000_0001); // BLT (taken) + BLTU (not taken)

        
        if (errors == 0)
            $display("ALL 10 CHECKS PASSED!");
        else
            $display("%0d CHECK(S) FAILED (final PC = 0x%02h)", errors, u1.addr);

        $finish;
    end

endmodule