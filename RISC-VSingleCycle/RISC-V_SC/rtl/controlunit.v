module controlunit (input wire [31:0] instr,
                    output wire ALUsrc,
                    output wire regWrite,
                    output wire ALUcontrol
);

wire [6:0] opcode = instr[6:0];

always @(*) begin
    case (opcode)
        : 
        default: 
    endcase
end
    
endmodule