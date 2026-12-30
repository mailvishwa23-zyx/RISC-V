module alu_control (
    input wire [1:0] ALUopE,
    input wire [2:0] funct3E,
    input wire funct7_5E,
    input wire opcode_5E,
    output reg [3:0] ALUcontrolE
);

localparam ADD     = 4'b0000;
localparam SUB     = 4'b0001;
localparam AND     = 4'b0010;
localparam OR      = 4'b0011;
localparam XOR     = 4'b0100;
localparam SLL     = 4'b0101;
localparam SRL     = 4'b0110;
localparam SRA     = 4'b0111;
localparam SLTU    = 4'b1000;
localparam SLT     = 4'b1001;
localparam DEFAULT = 4'b1111;

    always@(*) begin
        case (ALUopE)
            2'b00: begin
                ALUcontrolE = ADD;   // Always ADD for Load and Store operation
            end 
            2'b01: begin            // Branch operations (beq, bne, blt, bge, bgeu, bltu)
                case (funct3E)
                    3'b000,
                    3'b001: ALUcontrolE = SUB;  // (beq, bne)
                    3'b100,
                    3'b101: ALUcontrolE = SLT;  // (blt, bge)
                    3'b110,
                    3'b111: ALUcontrolE = SLTU; // (bltu, bgeu)
                    default: ALUcontrolE = DEFAULT;
                endcase
            end
            2'b10: begin
                case (funct3E)
                    3'b000: begin
                        if((funct7_5E && opcode_5E)) ALUcontrolE = SUB;
                        else ALUcontrolE = ADD; // ADD, ADDI
                    end 
                    3'b001: ALUcontrolE = SLL; // SLL, SLLI
                    3'b010: ALUcontrolE = SLT; // SLT, SLTI
                    3'b011: ALUcontrolE = SLTU;// SLTU, SLTUI
                    3'b100: ALUcontrolE = XOR; // XOR, XORI
                    3'b101: begin
                            if(funct7_5E == 1'b1) ALUcontrolE = SRA; // SRA, SRAI
                            else ALUcontrolE = SRL; // SRL, SRLI
                    end
                    3'b110: ALUcontrolE = OR;  // OR, ORI
                    3'b111: ALUcontrolE = AND; // AND, ANDI
                    default: ALUcontrolE = DEFAULT;
                endcase
            end
            default: ALUcontrolE = DEFAULT;
        endcase
    end

endmodule