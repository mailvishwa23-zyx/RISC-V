module immgen (input wire [31:0] instr,
               output reg [31:0] immout
);

wire [6:0] opcode = instr[6:0];

always @(*) begin
    case (opcode)
        7'b1100111,
        7'b0010011,
        7'b0000011: immout = {{20{instr[31]}},instr[31:20]}; // I type

        7'b0100011: immout = {{20{instr[31]}},instr[31:25], instr[11:7]}; // S type

        7'b1100011: immout = {{19{instr[31]}},instr[31],instr[7],instr[30:25], instr[11:8],1'b0}; // B type

        7'b0110111,
        7'b0010111: immout = {instr[31:12], 12'b0}; // U type

        7'b1101111: immout = {{11{instr[31]}},instr[31],instr[19:12],instr[20],instr[30:21],1'b0}; // J type
        
        default: immout = 32'b0;
    endcase
end

// Generating 32-bit immediate value from concatenated values to perform ALU operations, loading and other operations.
    
endmodule