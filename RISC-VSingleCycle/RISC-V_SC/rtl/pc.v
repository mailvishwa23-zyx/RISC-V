module pc (
    input wire [31:0] pc_next,
    input wire clk,
    input wire rst,
    output [31:0] pc
);

always@(posedge clk) begin
    if(rst) begin
        pc <= 0;
    end
    else begin
        pc <= pc_next + 4;
    end
end

endmodule