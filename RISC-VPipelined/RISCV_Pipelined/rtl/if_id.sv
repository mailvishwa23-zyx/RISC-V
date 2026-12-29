module IF_ID (
    input logic clk,
    input logic StallD,
    input logic FlushD,
    input logic rst,

    input logic [31:0] instrF,
    input logic [31:0] pcF,
    input logic [31:0] pc_plus4F,

    output logic [31:0] instrD,
    output logic [31:0] pcD,
    output logic [31:0] pc_plus4D,

);

    always@(posedge clk) begin
        if(!rst || FlushD) begin
            pcD <= 32'b0;
            instrD <= 32'b0;
            pc_plus4D <= 32'b0;
        end else if(StallD != 0) begin
            pcD <= pcF;
            instrD <= instrF;
            pc_plus4D <= pc_plus4F;
        end
    end
    
endmodule