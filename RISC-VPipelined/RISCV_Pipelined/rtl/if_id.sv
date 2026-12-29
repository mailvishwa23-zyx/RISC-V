module IF_ID (
    input logic clk,
    input logic StallD,
    input logic FlushD,
    input logic rst,

    input logic [31:0] instrF,
    input logic [31:0] pcF,

    output logic [31:0] instrD,
    output logic [31:0] pcD
);

    always@(posedge clk) begin
        if(!rst || FlushD) begin
            pcD <= 32'b0;
            instrd <= 32'b0;
        end else if(StallD != 0) begin
            pcD <= pcF;
            instrD <= instrF;
        end
    end
    
endmodule