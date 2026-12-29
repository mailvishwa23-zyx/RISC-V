module hazard_unit (
    input logic [4:0] rdata1D,
    input logic [4:0] rdata2D,
    input logic [4:0] rdata1E,
    input logic [4:0] rdata2E,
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
        if((regWriteM && rdata1E == rdM) && (rdata1E != 5'b0))       ForwardAE = 2'b01;
        else if((regWriteW && rdata1E == rdW) && (rdata1E != 5'b0))  ForwardAE = 2'b10; 
        else ForwardAE = 2'b00;

        if((regWriteM && rdata2E == rdM) && (rdata2E != 5'b0))       ForwardBE = 2'b01;
        else if((regWriteW && rdata2E == rdW) && (rdata2E != 5'b0))  ForwardBE = 2'b10; 
        else ForwardBE = 2'b00;
        // Forwarding Logic ends


        // Stalling Logic starts
        lwstall = regwback_0E && (rdata1D != 5'b0) && (rdata2D != 5'b0) && ((rdE == rdata1D) || (rdE == rdata2D));
        StallD  = lwstall;
        StallF  = lwstall;
        // Stalling Logic almost ends

        // Branch prediction starts
        FlushD = branch_taken;
        FlushE = lwstall || branch_taken;
        // Branch and Stalling Logic ends

    end
    
endmodule