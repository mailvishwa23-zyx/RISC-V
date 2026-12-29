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
    input logic branch_taken,

    output logic StallD,
    output logic StallF,
    output logic FlushD,
    output logic FlushE,
    output logic lwstall,
    output logic [1:0] ForwardAE,
    output logic [1:0] ForwardBE
);

    always@(*) begin
       
       // Forwarding Logic starts
        if((regWriteM && rs1E == rdM) && (rs1E != 5'b0))       ForwardAE = 2'b01;
        else if((regWriteW && rs1E == rdW) && (rs1E != 5'b0))  ForwardAE = 2'b10; 
        else ForwardAE = 2'b00;

        if((regWriteM && rs2E == rdM) && (rs2E != 5'b0))       ForwardBE = 2'b01;
        else if((regWriteW && rs2E == rdW) && (rs2E != 5'b0))  ForwardBE = 2'b10; 
        else ForwardBE = 2'b00;
        // Forwarding Logic ends


        // Stalling Logic starts
        lwstall = regwback_0E && (rdE != 5'b0) && ((rdE == rs1D) || (rdE == rs2D));
        StallD  = lwstall;
        StallF  = lwstall;
        // Stalling Logic almost ends

        // Branch prediction starts
        FlushD = branch_taken;
        FlushE = lwstall || branch_taken;
        // Branch and Stalling Logic ends

    end
    
endmodule