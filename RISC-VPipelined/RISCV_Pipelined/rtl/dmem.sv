module data_mem (
    input wire clk,
    input wire [31:0] addressM,
    input wire [31:0] write_dataM,
    input wire [2:0] funct3M,
    input wire memwriteM,
    input wire memreadM,
    output reg [31:0] read_dataM
);

    reg [31:0] mem [0:255];
    wire [7:0] addr;
    wire [1:0] byte_offset;
    assign addr = addressM[9:2];
    assign byte_offset = addressM[1:0];


    integer i;

    initial begin
        for(i = 0; i <= 255; i++) begin
            mem[i] = 32'b0;
        end
    end

    always@(posedge clk) begin  // sw, sh, sb
    if(memwriteM) begin
        case (funct3M) 
            3'b000: begin
                case (byte_offset)
                    2'b00: mem[addr][7:0] <= write_dataM[7:0];
                    2'b01: mem[addr][15:8] <= write_dataM[7:0];
                    2'b10: mem[addr][23:16] <= write_dataM[7:0];
                    2'b11: mem[addr][31:24] <= write_dataM[7:0];
                endcase
            end
            3'b001: begin
                if(byte_offset[1] == 1'b0)begin
                    mem[addr][15:0] <= write_dataM[15:0];
                end else begin
                    mem[addr][31:16] <= write_dataM[15:0];
                end
            end
            3'b010: begin
                mem[addr] <= write_dataM;
            end
            default: ;
        endcase
    end
    end

    reg [7:0] sel_byte;
    reg [15:0] sel_half;

    always@(*) begin
        case (byte_offset)
            2'b00: sel_byte = mem[addr][7:0];
            2'b01: sel_byte = mem[addr][15:8];
            2'b10: sel_byte = mem[addr][23:16];
            2'b11: sel_byte = mem[addr][31:24]; 
        endcase
        sel_half = (byte_offset[1])? mem[addr][31:16] : mem[addr][15:0];

        read_dataM = 32'b0;
        if(memreadM) begin
            case (funct3M) 
                3'b000: read_dataM = {{24{sel_byte[7]}}, sel_byte};
                3'b001: read_dataM = {{16{sel_half[15]}}, sel_half};
                3'b010: read_dataM = mem[addr];
                3'b100: read_dataM = {24'd0, sel_byte};
                3'b101: read_dataM = {16'd0, sel_half};
                default: read_dataM = 32'b0;
            endcase
        end
    end

endmodule