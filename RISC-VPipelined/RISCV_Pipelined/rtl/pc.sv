module pc (
    input logic clk,
    input logic rst,
    input logic StallF,
    input logic branch_taken,  // branch signal from control && branch completion signal from ALU
    input logic jump,
    input logic jalr,
    input logic [31:0] jalr_offset,
    input logic [31:0] immout,
    input logic [31:0] pcE,
    output logic [31:0] pc,
    output logic [31:0] pc_plus4
);

logic [31:0] pc_plus4; 
logic [31:0] pc_jalr;
logic [31:0] pc_next;
logic [31:0] pc_target;

    adder inst1(.a(pc), .b(32'd4), .out(pc_plus4));
    adder inst2(.a(pcE), .b(immout), .out(pc_target));

    assign pc_jalr = {jalr_offset[31:1], 1'b0};  

    assign pc_next = (jalr)                 ? pc_jalr   :
                     (branch_taken || jump) ? pc_target :
                                              pc_plus4  ;

    always @(posedge clk) begin
        if(!rst) begin
            pc <= 32'b0;
        end else if(!StallF) begin 
            pc <= pc_next;
        end 
    end

endmodule