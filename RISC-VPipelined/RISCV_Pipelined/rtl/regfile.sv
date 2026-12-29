module regfile(input logic clk,
               input logic rst,
               input logic regWriteW,
               input logic [4:0] rs1D,
               input logic [4:0] rs2D,
               input logic [4:0] rdW,
               input logic [31:0] WritedataW,
               output logic [31:0] rdata1D,
               output logic [31:0] rdata2D 
);

 reg [31:0] registers[0:31];

 integer i;

 always@(negedge clk) begin
    if (!rst) begin
        for(i = 0; i < 32; i++)  registers[i] <= 0;
    end
    else if(regWriteW && rdW != 0) begin
        registers[rdW] <= WritedataW;   
    end
 end

 always@(*) begin
    rdata1D = (rs1D == 0)? 32'b0 : registers[rs1D];
    rdata2D = (rs2D == 0)? 32'b0 : registers[rs2D];
 end

// 32 32-bit register file.

endmodule