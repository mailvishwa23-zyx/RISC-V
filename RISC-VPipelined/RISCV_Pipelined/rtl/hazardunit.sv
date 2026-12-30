module hazard_unit (
    input logic [4:0] rs1D,
    input logic [4:0] rs2D,
    input logic [4:0] rs1E,
    input logic [4:0] rs2E,
    input logic [4:0] rdM,
    input logic [4:0] rdW,
    input logic [4:0] rdE,
    input logic regwback_0E,
    input logic regWriteM,
    input logic regWriteW,
    input logic branch_takenE,
    input logic jumpE,
    input logic jalrE,
    input logic rs1D_used,
    input logic rs2D_used,

    output logic StallD,
    output logic StallF,
    output logic FlushD,
    output logic FlushE,
    output logic lwstall,
    output logic [1:0] ForwardAE,
    output logic [1:0] ForwardBE
);

    always@(*) begin
       
        if((regWriteM && rs1E == rdM) && (rs1E != 5'b0))       ForwardAE = 2'b01;
        else if((regWriteW && rs1E == rdW) && (rs1E != 5'b0))  ForwardAE = 2'b10; 
        else ForwardAE = 2'b00;

        if((regWriteM && rs2E == rdM) && (rs2E != 5'b0))       ForwardBE = 2'b01;
        else if((regWriteW && rs2E == rdW) && (rs2E != 5'b0))  ForwardBE = 2'b10; 
        else ForwardBE = 2'b00;


        lwstall = regwback_0E && (rdE != 5'b0) && (((rdE == rs1D) && rs1D_used) || ((rdE == rs2D) && rs2D_used));
        StallD  = lwstall;
        StallF  = lwstall;

        FlushD = branch_takenE || jumpE || jalrE;
        FlushE = lwstall || branch_takenE || jumpE || jalrE;

    end
    
endmodule