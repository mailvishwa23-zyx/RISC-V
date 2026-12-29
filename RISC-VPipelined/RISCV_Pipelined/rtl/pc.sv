module pc (
    input logic clk,
    input logic rst,
    input logic StallF,
    input logic branch_takenE,  // branch signal from control && branch completion signal from ALU
    input logic jumpE,
    input logic jalrE,
    input logic [31:0] jalr_offsetE,
    input logic [31:0] immoutE,
    input logic [31:0] pcE,
    output logic [31:0] pcF,
    output logic [31:0] pc_plus4F
);

logic [31:0] pc_jalr;
logic [31:0] pc_next;
logic [31:0] pc_target;

    adder inst1(.a(pcF), .b(32'd4), .out(pc_plus4F));
    adder inst2(.a(pcE), .b(immoutE), .out(pc_target));

    assign pc_jalr = {jalr_offsetE[31:1], 1'b0};  

    assign pc_next = (jalrE)                  ? pc_jalr   :
                     (branch_takenE || jumpE) ? pc_target :
                                                pc_plus4F ;

    always @(posedge clk) begin
        if(!rst) begin
            pcF <= 32'b0;
        end else if(!StallF) begin 
            pcF <= pc_next;
        end 
    end

endmodule