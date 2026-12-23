`timescale 1ns/1ps
module tb_riscvsc;

    reg clk = 1'b0;
    reg rst = 1'b0;

    reg [31:0] regs [0:31];
    integer i;
    integer errors = 0;

    top u1 (.clk(clk), .rst(rst));

    always #5 clk = ~clk;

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

        $readmemh("programs/instructiontest2.hex", u1.instruction_memory.memory);

        rst = 1'b0;
        #20;
        rst = 1'b1;

        // Stops once the function returns via JALR to the halt loop at 0x5C
        for (i = 0; i < 60; i = i + 1) begin
            @(posedge clk);
            if (u1.addr == 32'h0000_005C) i = 60;
        end
        #1;

        $display("\n--- RV32I Full Sweep + Stack Call Test ---");
        check_reg(5'd0,  32'h0000_0000); // x0 hardwired to 0
        check_reg(5'd1,  32'h0000_005C); // ra saved & restored from stack
        check_reg(5'd2,  32'h0000_0100); // sp balanced after push/pop
        check_reg(5'd3,  32'h0000_1004); // AUIPC (PC + imm)
        check_reg(5'd6,  32'h0000_0007); // SUB
        check_reg(5'd7,  32'hFFFF_FFFF); // XOR
        check_reg(5'd8,  32'h0000_0007); // AND + saved/restored across call
        check_reg(5'd9,  32'h0000_0038); // SLL
        check_reg(5'd10, 32'h0000_0001); // SLT (signed)
        check_reg(5'd11, 32'h0000_0000); // SLTU (unsigned)
        check_reg(5'd12, 32'hFFFF_FFFF); // SRA (register arithmetic shift)
        check_reg(5'd13, 32'h1FFF_FFFF); // SRL (register logical shift)
        check_reg(5'd14, 32'h0000_0008); // BNE + BGE + BGEU (taken & not-taken)
        check_reg(5'd15, 32'h0000_001E); // SLLI + stack function return value (30)

        if (errors == 0 && u1.addr == 32'h0000_005C)
            $display("ALL 14 CHECKS PASSED! RV32I Single-Cycle Verified.");
        else
            $display("%0d CHECK(S) FAILED (final PC = 0x%02h)", errors, u1.addr);

        $finish;
    end

endmodule