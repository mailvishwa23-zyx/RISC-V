module imem  (input wire [31:0] addrF,
        output wire [31:0] instrF
);

reg [31:0] memory [0:1023];

assign instrF = memory[addrF[11:2]];   // Because addr increases by 4 for every instruction, we divide it by 4.
    
endmodule