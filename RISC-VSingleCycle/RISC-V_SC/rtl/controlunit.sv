module controlunit (input wire [31:0] instr,
                    output reg [1:0] ALUsrcA, // 00: rs1, 01: auipc, 10: lui 
                    output reg ALUsrcB, // 0: rs2, 1: imm
                    output reg regWrite, 
                    output reg [1:0] ALUop,
                    output reg memwrite,
                    output reg memread,
                    output reg branch,
                    output reg [1:0] regwback,  // 00:ALU, 01: regwback, 10: PC + 4
                    output reg jump,
                    output reg jalr
);

wire [6:0] opcode = instr[6:0];

always @(*) begin

    regWrite = 1'b0;
    memwrite = 1'b0;
    memread  = 1'b0;
    branch   = 1'b0;
    regwback = 2'b0;
    jump     = 1'b0;
    jalr     = 1'b0;
    ALUsrcA  = 2'b0;
    ALUsrcB  = 1'b0;
    ALUop    = 2'b0; // 00 indicates always add, 01 indicates always subtracr, 10 indicates decode funct3 and funct7

    case (opcode)
        7'b0000011: begin   // Load instructions 
            memread = 1'b1;
            regWrite = 1'b1;
            ALUsrcB = 1'b1;
            regwback = 2'b01;
        end

        7'b0100011: begin   // Store instructions
            memwrite = 1'b1;
            ALUsrcB = 1'b1;            
        end
        
        7'b0110111: begin   // Load upper immediate
            regWrite = 1'b1;
            ALUsrcB = 1'b1;   // Select U-imm
            ALUsrcA = 2'b10; // Select 0
        end        
        7'b0010111: begin   // Add upper immediate
            regWrite = 1'b1;
            ALUsrcA = 2'b01; // Select PC 
            ALUsrcB = 1'b1;  // Select U-imm 
        end
        
        7'b0010011: begin // I-type ALU 
            ALUop = 2'b10;
            ALUsrcB = 1'b1;
            regWrite = 1'b1;
        end

        7'b1100111: begin  // JALR 
            ALUsrcB = 1'b1;
            regWrite = 1'b1; 
            jalr = 1'b1;
            jump = 1'b1;
            regwback = 2'b10; // PC + 4
        end

        7'b1100011: begin // Branch Instructions
            ALUop = 2'b01;
            branch = 1'b1;
        end  

        7'b0110011: begin  // R-type
            ALUop = 2'b10;
            regWrite = 1'b1;
        end      

        7'b1101111: begin // J type
            regWrite = 1'b1;
            ALUsrcB = 1'b1;
            jump = 1'b1;
            regwback = 2'b1;
        end
        default: begin
            regWrite = 1'b0;
            memwrite = 1'b0;
            memread  = 1'b0;
            branch   = 1'b0;
            regwback = 2'b0;
            jump     = 1'b0;
            jalr     = 1'b0;
            ALUsrcA  = 2'b0;
            ALUsrcB  = 1'b0;
            ALUop    = 2'b0;
        end
    endcase
end
    
endmodule