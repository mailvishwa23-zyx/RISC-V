module MEM_WB (
    input logic clk,
    input logic rst,

    input logic regWriteM,
    input logic [1:0] regwbackM,
    input logic [4:0] rdM,
    input logic [31:0] read_dataM,
    input logic [31:0] pc_plus4M,
    input logic [31:0] ALUresultM,

    output logic regWriteW,
    output logic [1:0] regwbackW,
    output logic [4:0] rdW,
    output logic [31:0] read_dataW,
    output logic [31:0] pc_plus4W,
    output logic [31:0] ALUresultW
);

    always_ff @(posedge clk) begin : mem_wb
        if(!rst) begin
            regWriteW <= 1'b0;
            regwbackW <= 2'b0;
            rdW <= 5'b0;
            read_dataW <= 32'b0;
            pc_plus4W <= 32'b0;
            ALUresultW <= 32'b0;
        end else begin
            regWriteW <= regWriteM;
            regwbackW <= regwbackM;
            rdW <= rdM;
            read_dataW <= read_dataM;
            pc_plus4W <= pc_plus4M;
            ALUresultW <= ALUresultM;
        end
    end
    
endmodule