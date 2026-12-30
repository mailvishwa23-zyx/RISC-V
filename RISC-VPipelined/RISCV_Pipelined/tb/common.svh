    reg clk = 1'b0;
    reg rst = 1'b0;
    reg [31:0] regs [0:31];
    integer i;
    integer errors = 0;
    integer checks = 0;
    integer cycles = 0;
    integer stalls = 0;

    top u1 (.clk(clk), .rst(rst));

    always #5 clk = ~clk;

    always @(negedge clk) begin
        if (!rst) begin
            for (i = 0; i < 32; i = i + 1)
                regs[i] <= 32'b0;
        end else if (u1.regWriteW && u1.rdW != 5'd0) begin
            regs[u1.rdW] <= u1.resultdataW;
        end
    end

    always @(posedge clk) begin
        if (rst) begin
            cycles = cycles + 1;
            if (u1.lwstall)
                stalls = stalls + 1;
            if (cycles > 2000)
                $fatal(1, "TIMEOUT | PC=0x%08h | stalls=%0d", u1.pcF, stalls);
        end
    end

    task start_test;
        input string image;
        input integer words;
        integer fd;
        integer j;
        begin
            $dumpfile("sim/dump.vcd");
            $dumpvars(0, u1);
            fd = $fopen(image, "r");
            if (fd == 0)
                $fatal(1, "Cannot open %s", image);
            $fclose(fd);
            for (j = 0; j < 1024; j = j + 1)
                u1.instruction_memory.memory[j] = 32'h00000013;
            $readmemh(image, u1.instruction_memory.memory, 0, words - 1);
            #21;
            rst = 1'b1;
        end
    endtask

    task wait_for_halt;
        input [31:0] halt_pc;
        begin
            if (u1.instruction_memory.memory[halt_pc >> 2] !== 32'h0000006f)
                $fatal(1, "Missing halt instruction at 0x%08h", halt_pc);
            @(negedge clk);
            while (!(u1.pcE === halt_pc && u1.jumpE === 1'b1 &&
                     u1.jalrE === 1'b0 && u1.immoutE === 32'd0))
                @(negedge clk);
            repeat (2) @(negedge clk);
            #1;
        end
    endtask

    task check_reg;
        input [4:0] r;
        input [31:0] expected;
        begin
            checks = checks + 1;
            if (regs[r] === expected && u1.register_file.registers[r] === expected)
                $display("PASS | x%-2d = 0x%08h", r, regs[r]);
            else begin
                $display("FAIL | x%-2d = 0x%08h | shadow 0x%08h | expected 0x%08h",
                         r, u1.register_file.registers[r], regs[r], expected);
                errors = errors + 1;
            end
        end
    endtask

    task check_mem;
        input [31:0] addr;
        input [31:0] expected;
        reg [31:0] actual;
        begin
            checks = checks + 1;
            actual = u1.data_memory.mem[addr >> 2];
            if (actual === expected)
                $display("PASS | mem[0x%03h] = 0x%08h (%0d)", addr[11:0], actual, $signed(actual));
            else begin
                $display("FAIL | mem[0x%03h] = 0x%08h (expected 0x%08h)", addr[11:0], actual, expected);
                errors = errors + 1;
            end
        end
    endtask

    task check_count;
        input string label;
        input integer actual;
        input integer expected;
        begin
            checks = checks + 1;
            if (actual === expected)
                $display("PASS | %s = %0d", label, actual);
            else begin
                $display("FAIL | %s = %0d (expected %0d)", label, actual, expected);
                errors = errors + 1;
            end
        end
    endtask

    task finish_test;
        begin
            $display("Cycles = %0d | Load-use stalls = %0d", cycles, stalls);
            if (errors != 0)
                $fatal(1, "%0d OF %0d CHECKS FAILED", errors, checks);
            $display("ALL %0d CHECKS PASSED!", checks);
            $finish;
        end
    endtask
