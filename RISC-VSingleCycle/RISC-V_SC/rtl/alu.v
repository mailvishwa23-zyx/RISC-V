module alu (input wire [31:0] A,
            input wire [31:0] B,
            input wire [3:0] alu_ctrl,
            output wire [31:0] Y,
            output wire Zflag
);

always @(*) begin
    case (alu_sel)
        2'b0000: Y = A + B; //ADD
        2'b0001: Y = A - B; //SUB
        2'b0010: Y = A & B; // AND
        2'b0011: Y = A | B; // OR
        2'b0100: Y = A ^ B; // XOR
        2'b0101: Y = A << B[4:0]; // SLL
        2'b0110: Y = A >> B[4:0]; // SRL
        2'b0111: Y = $signed(A) >>> B[4:0]; //SRA
        2'b1000: Y = (A < B)?  32'b1 : 32'b0; //SLTU
        2'b1001: Y = ($signed(A) < $signed(B))? 32'b1 : 32'b0; //SLT
        default: Y = 32'b0; 
    endcase
end

assign Zflag = (Y == 32'b0);
    
endmodule