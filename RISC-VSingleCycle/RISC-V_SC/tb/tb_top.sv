`timescale 1ns/1ps
module tb_riscvsc;

    reg clk = 1'b0;
    reg rst = 1'b0;

    top u1(.clk(clk), .rst(rst));

    always #5 clk = ~clk;


    initial begin
    
        $dumpfile("sim/dump.vcd");
        $dumpvars(0, tb_riscvsc);
    
        clk = 0;
        rst = 0;

        
        $readmemh("programs/program.hex", u1.instruction_memory.memory);

        #20;
        rst = 1;
        #1000
        $finish;

    end

    
endmodule