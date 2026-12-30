module controlunit (
    input wire [31:0] instrD,
    output reg [1:0] ALUsrcAD, // 00: rs1, 01: auipc, 10: lui 
    output reg ALUsrcBD, // 0: rs2, 1: imm
    output reg regWriteD, 
    output reg [1:0] ALUopD,
    output reg memwriteD,
    output reg memreadD,
    output reg branchD,
    output reg [1:0] regwbackD,  // 00:ALU, 01: memtoreg, 10: PC + 4
    output reg jumpD,
    output reg jalrD,
    output reg rs1D_used,
    output reg rs2D_used
);

wire [6:0] opcode = instrD[6:0];

always @(*) begin

    regWriteD = 1'b0;
    memwriteD = 1'b0;
    memreadD  = 1'b0;
    branchD   = 1'b0;
    regwbackD = 2'b0;
    jumpD     = 1'b0;
    jalrD     = 1'b0;
    ALUsrcAD  = 2'b0;
    ALUsrcBD  = 1'b0;
    ALUopD    = 2'b0; // 00 indicates always add, 01 indicates always subtract, 10 indicates decode funct3 and funct7
    rs1D_used      = 1'b0;
    rs2D_used      = 1'b0;

    case (opcode)
        7'b0000011: begin   // Load instructions 
            memreadD = 1'b1;
            regWriteD = 1'b1;
            ALUsrcBD = 1'b1;
            regwbackD = 2'b01;
            rs1D_used = 1'b1;
        end

        7'b0100011: begin   // Store instructions
            memwriteD = 1'b1;
            ALUsrcBD = 1'b1;        
            rs1D_used = 1'b1;
            rs2D_used = 1'b1;     
        end
        
        7'b0110111: begin   // Load upper immediate
            regWriteD = 1'b1;
            ALUsrcBD = 1'b1;   // Select U-imm
            ALUsrcAD = 2'b10;  // Select 0
        end        
        7'b0010111: begin   // Add upper immediate
            regWriteD = 1'b1;
            ALUsrcAD = 2'b01; // Select PC 
            ALUsrcBD = 1'b1;  // Select U-imm 
        end
        
        7'b0010011: begin // I-type ALU 
            ALUopD = 2'b10;
            ALUsrcBD = 1'b1;
            regWriteD = 1'b1;
            rs1D_used = 1'b1;
        end

        7'b1100111: begin  // JALR 
            ALUsrcBD = 1'b1;
            regWriteD = 1'b1; 
            jalrD = 1'b1;
            jumpD = 1'b1;
            regwbackD = 2'b10; // PC + 4
            rs1D_used = 1'b1;
        end

        7'b1100011: begin // Branch Instructions
            ALUopD = 2'b01;
            branchD = 1'b1;
            rs1D_used = 1'b1;
            rs2D_used = 1'b1;
        end  

        7'b0110011: begin  // R-type
            ALUopD = 2'b10;
            regWriteD = 1'b1;
            rs1D_used = 1'b1;
            rs2D_used = 1'b1;
        end      

        7'b1101111: begin // J type
            regWriteD = 1'b1;
            jumpD = 1'b1;
            regwbackD = 2'b10; // PC + 4
        end

        default: begin
            regWriteD = 1'b0;
            memwriteD = 1'b0;
            memreadD  = 1'b0;
            branchD   = 1'b0;
            regwbackD = 2'b0;
            jumpD     = 1'b0;
            jalrD     = 1'b0;
            ALUsrcAD  = 2'b0;
            ALUsrcBD  = 1'b0;
            ALUopD    = 2'b0;
            rs1D_used      = 1'b0;
            rs2D_used      = 1'b0;
        end
    endcase
end
    
endmodule