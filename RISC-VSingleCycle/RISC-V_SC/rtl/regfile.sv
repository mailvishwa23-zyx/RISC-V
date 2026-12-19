module regfile(input wire clk,
               input wire rst,
               input wire regWrite,
               
               input wire [4:0] rs1,
               input wire [4:0] rs2,
               input wire [4:0] rd,
               input wire [31:0] Writedata,
               
               output wire [31:0] rdata1,
               output wire [31:0] rdata2
               
               );

 reg [31:0] registers[0:31];

 integer i;

 always@(posedge clk) begin
    if (rst) begin
        for(i = 0; i < 32; i++) begin
            registers[i] <= 0;
        end
    end
    else if(regWrite && rd != 0)begin
        registers[rd] <= Writedata;
    end   
    end
 
assign rdata1 = (rd == 0)? 32'b0 : registers[rs1];
assign rdata2 = (rd == 0)? 32'b0 : registers[rs2];


// 32 32-bit register file.

endmodule
