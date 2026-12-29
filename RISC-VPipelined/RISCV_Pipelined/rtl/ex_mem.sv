module EX_MEM (
    input logic clk,
    input logic rst,

    input logic regWriteE,
    input logic memwriteE,
    input logic memreadE,
    input logic [1:0] regwbackE,

    input logic [31:0] ALUresultE,
    input logic [31:0] write_dataE,

    output logic regwriteM,
    output logic memwriteM,
    output logic memreadM,
    output logic [1:0] regwbackM,
    output logic [31:0] ALUresultM,
    output logic [31:0] write_dataM
);

    always@(posedge clk) begin
        if(!rst) begin
            regWriteM <= 1'b0;
            memwriteM <= 1'b0;
            memreadM <= 1'b0;
            regwbackM <= 2'b0;
            ALUresultM <= 32'b0;
            write_dataM <= 32'b0;
        end else begin
            regWriteM <= regWriteE;
            memwriteM <= memwriteE;
            memreadM <= memreadE;
            regwbackM <= regwbackE;
            ALUresultM <= ALUresultE;
            write_dataM <= write_dataE;
        end
    end
    
endmodule