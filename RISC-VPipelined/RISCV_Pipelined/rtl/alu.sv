module alu (input wire [31:0] A,
            input wire [31:0] B,
            input wire [3:0] alu_ctrlE,
            output reg [31:0] Y,
            output wire Zflag
);

localparam ADD  = 4'b0000;
localparam SUB  = 4'b0001;
localparam AND  = 4'b0010;
localparam OR   = 4'b0011;
localparam XOR  = 4'b0100;
localparam SLL  = 4'b0101;
localparam SRL  = 4'b0110;
localparam SRA  = 4'b0111;
localparam SLTU = 4'b1000;
localparam SLT  = 4'b1001;

always @(*) begin
    case (alu_ctrlE)
        ADD : Y = A + B; //ADD
        SUB : Y = A - B; //SUB
        AND : Y = A & B; // AND
        OR  : Y = A | B; // OR
        XOR : Y = A ^ B; // XOR
        SLL : Y = A << B[4:0]; // SLL
        SRL : Y = A >> B[4:0]; // SRL
        SRA : Y = $signed(A) >>> B[4:0]; //SRA
        SLTU: Y = (A < B)?  32'b1 : 32'b0; //SLTU
        SLT : Y = ($signed(A) < $signed(B))? 32'b1 : 32'b0; //SLT
        default: Y = 32'b0; 
    endcase
end

assign Zflag = (Y == 32'b0);

    
endmodule