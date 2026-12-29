module ID_EX (
    input logic clk,
    input logic FlushE,
    input logic rst,

    input logic [31:0] pcD,
    input logic [31:0] pc_plus4D,
    input logic [1:0] ALUsrcAD, // 00: rdata1, 01: auipc, 10: lui 
    input logic ALUsrcBD, // 0: rdata2, 1: imm
    input logic regWriteD, 
    input logic [1:0] ALUopD,
    input logic memwriteD,
    input logic memreadD,
    input logic branchD,
    input logic [1:0] regwbackD,  // 00:ALU, 01: memtoreg, 10: PC + 4
    input logic jumpD,
    input logic jalrD,
    input logic [31:0] rdata1D,
    input logic [31:0] rdata2D,
    input logic [31:0] immoutD,
    input logic [4:0] rs1D, rs2D,
    input logic [4:0] rdD,
    input logic [2:0] funct3D,
    input logic funct7_5D,
    input logic opcode_5D,

    output logic [31:0] pcE,
    output logic [31:0] pc_plus4E,
    output logic [1:0] ALUsrcAE, // 00: rdata1, 01: auipc, 10: lui 
    output logic ALUsrcBE, // 0: rdata2, 1: imm
    output logic regWriteE, 
    output logic [1:0] ALUopE,
    output logic memwriteE,
    output logic memreadE,
    output logic branchE,
    output logic [1:0] regwbackE,  // 00:ALU, 01: memtoreg, 10: PC + 4
    output logic jumpE,
    output logic jalrE,
    output logic [31:0] rdata1E,
    output logic [31:0] rdata2E,
    output logic [31:0] immoutE,
    output logic [4:0] rs1E, rs2E,
    output logic [4:0] rdE,
    output logic [2:0] funct3E,
    output logic funct7_5E,
    output logic opcode_5E
);

    always@(posedge clk) begin
        if(!rst || FlushE) begin
            pcE <= 32'b0;
            pc_plus4E <= 32'b0;
            ALUsrcAE <= 2'b0;
            ALUsrcBE <= 1'b0;
            regWriteE <= 1'b0;
            ALUopE <= 2'b0;
            memwriteE <= 1'b0;
            memreadE <= 1'b0;
            branchE <= 1'b0;
            regwbackE <= 2'b0;
            jumpE <= 1'b0;
            jalrE <= 1'b0;
            rdata1E <= 32'b0;
            rdata2E <= 32'b0;
            immoutE <= 32'b0;
            rs1E <= 5'b0;
            rs2E <= 5'b0;
            rdE <= 5'b0;
            funct3E <= 3'b0;
            funct7_5E <= 1'b0;
            opcode_5E <= 1'b0;
        end 
        else begin
            pcE <= pcD;
            pc_plus4E <= pc_plus4D;
            ALUsrcAE <= ALUsrcAD;
            ALUsrcBE <= ALUsrcBD;
            regWriteE <= regWriteD;
            ALUopE <= ALUopD;
            memwriteE <= memwriteD;
            memreadE <= memreadD;
            branchE <= branchD;
            regwbackE <= regwbackD;
            jumpE <= jumpD;
            jalrE <= jalrD;
            rdata1E <= rdata1D;
            rdata2E <= rdata2D;
            immoutE <= immoutD;
            rs1E <= rs1D;
            rs2E <= rs2D;
            rdE <= rdD;
            funct3E <= funct3D;
            funct7_5E <= funct7_5D;
            opcode_5E <= opcode_5D;
        end
    end
    
endmodule