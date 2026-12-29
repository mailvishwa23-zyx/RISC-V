module EX_MEM (
    input logic clk,
    input logic rst,

    input logic regWriteE,
    input logic memwriteE,
    input logic memreadE,
    input logic [4:0] rdE,
    input logic [1:0] regwbackE,

    input logic [31:0] ALUresultE,
    input logic [31:0] write_dataE,
    input logic [31:0] pc_plus4E,
    input logic [2:0] funct3E,

    output logic regWriteM,
    output logic memwriteM,
    output logic memreadM,
    output logic [4:0] rdM,
    output logic [1:0] regwbackM,
    output logic [31:0] ALUresultM,
    output logic [31:0] write_dataM,
    output logic [31:0] pc_plus4M,
    output logic [2:0] funct3M
);

    always@(posedge clk) begin
        if(!rst) begin
            regWriteM <= 1'b0;
            memwriteM <= 1'b0;
            memreadM <= 1'b0;
            rdM <= 5'b0;
            regwbackM <= 2'b0;
            ALUresultM <= 32'b0;
            write_dataM <= 32'b0;
            pc_plus4M <= 32'b0;
            funct3M <= 3'b0;
        end else begin
            regWriteM <= regWriteE;
            memwriteM <= memwriteE;
            memreadM <= memreadE;
            rdM <= rdE;
            regwbackM <= regwbackE;
            ALUresultM <= ALUresultE;
            write_dataM <= write_dataE;
            pc_plus4M <= pc_plus4E;
            funct3M <= funct3E;
        end
    end
    
endmodule