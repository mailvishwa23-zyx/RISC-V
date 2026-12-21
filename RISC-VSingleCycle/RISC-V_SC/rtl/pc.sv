module pc (
    input wire clk,
    input wire rst,
    input wire branch_taken,  // branch signal from control && branch completion signal from ALU
    input wire jump,
    input wire jalr,
    input wire [31:0] jalr_offset,
    input wire [31:0] immout,
    output reg [31:0] pc
);

wire [31:0] pc_plus4; 
wire [31:0] pc_jalr;
wire [31:0] pc_next;
wire [31:0] pc_target;

    adder inst1(.a(pc), .b(32'd4), .out(pc_plus4));
    adder inst2(.a(pc), .b(immout), .out(pc_target));

    assign pc_jalr = {jalr_offset[31:1], 1'b0};  

    assign pc_next = (jalr)                 ? pc_jalr   :
                     (branch_taken || jump) ? pc_target :
                                              pc_plus4  ;

    always @(posedge clk) begin
        if(!rst) begin
            pc <= 32'b0;
        end else begin 
            pc <= pc_next;
        end 
    end

endmodule