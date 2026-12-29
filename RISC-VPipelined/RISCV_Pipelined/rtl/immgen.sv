module immgen (input wire [31:0] instrD,
               output reg [31:0] immoutD
);

wire [6:0] opcode = instrD[6:0];

always @(*) begin
    case (opcode)
        7'b1100111,
        7'b0010011,
        7'b0000011: immoutD = {{20{instrD[31]}},instrD[31:20]}; // I type

        7'b0100011: immoutD = {{20{instrD[31]}},instrD[31:25], instrD[11:7]}; // S type

        7'b1100011: immoutD = {{19{instrD[31]}},instrD[31],instrD[7],instrD[30:25], instrD[11:8],1'b0}; // B type

        7'b0110111,
        7'b0010111: immoutD = {instrD[31:12], 12'b0}; // U type

        7'b1101111: immoutD = {{11{instrD[31]}},instrD[31],instrD[19:12],instrD[20],instrD[30:21],1'b0}; // J type
        
        default: immoutD = 32'b0;
    endcase
end

// Generating 32-bit immediate value from concatenated values to perform ALU operations, loading and other operations.
    
endmodule