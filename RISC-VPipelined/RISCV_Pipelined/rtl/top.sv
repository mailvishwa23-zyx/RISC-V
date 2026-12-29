module top (
    input clk, 
    input rst
);

    wire [31:0] instr;
    wire [31:0] addr;
    wire [6:0] opcode  = instr[6:0];
    wire [2:0] funct3  = instr[14:12];
    wire [6:0] funct7  = instr[31:25];
    wire [4:0] rs1     = instr[19:15];
    wire [4:0] rs2     = instr[24:20];
    wire [4:0] rd      = instr[11:7];
    wire [3:0] ALUcontrol;
    wire [1:0] ALUop;
    wire jump, jalr;
    wire [31:0] A, B;
    wire [31:0] Y;
    wire Zflag;
    wire [31:0] Writedata;  // RegisterFile
    wire [31:0] rdata1;
    wire [31:0] rdata2;
    wire branch_taken;
    wire Y0;
    wire [31:0] jalr_offset;
    wire [31:0] immout;
    wire[1:0] ALUsrcA;
    wire ALUsrcB;
    wire regWrite;
    wire memwrite;
    wire memread;
    wire branch;
    wire [1:0] regwback;
    wire [31:0] read_data;

    assign A = (ALUsrcA == 2'b00)? rdata1   : 
               (ALUsrcA == 2'b01)? addr     : 
               (ALUsrcA == 2'b10)? 32'b0    :
                                   32'b0    ;

    assign B = (ALUsrcB)? immout : rdata2;

    assign Writedata = (regwback == 2'b00)?  Y              :
                       (regwback == 2'b01)?  read_data      :
                       (regwback == 2'b10)? (addr + 32'd4)  :
                                             32'b0          ;

    assign Y0 = Y[0];

    assign branch_taken = branch && 
                            ((funct3 == 3'b000 && Zflag) ||
                            (funct3 == 3'b001 && ~Zflag) ||
                            (funct3 == 3'b100 && Y0)     ||
                            (funct3 == 3'b101 && ~Y0)    ||
                            (funct3 == 3'b110 && Y0)     || 
                            (funct3 == 3'b111 && ~Y0))    ;


    assign jalr_offset = rdata1 + immout;

    pc program_counter(.clk(clk),
                        .rst(rst), 
                        .branch_taken(branch_taken), 
                        .jump(jump), 
                        .jalr(jalr), 
                        .jalr_offset(jalr_offset), 
                        .immout(immout),
                        .pc(addr));


    imem instruction_memory(.addr(addr), 
                            .instr(instr));

    regfile register_file(.clk(clk), 
                          .rst(rst), 
                          .regWrite(regWrite), 
                          .rs1(rs1), 
                          .rs2(rs2), 
                          .rd(rd), 
                          .Writedata(Writedata), 
                          .rdata1(rdata1), 
                          .rdata2(rdata2));

    alu arithmetic_logicuint(.A(A), 
                             .B(B), 
                             .alu_ctrl(ALUcontrol), 
                             .Y(Y), 
                             .Zflag(Zflag)); 

    alu_control alucontrol(.ALUop(ALUop), 
                           .funct3(funct3), 
                           .funct7_5(funct7[5]), 
                           .opcode_5(opcode[5]), 
                           .ALUcontrol(ALUcontrol));

    controlunit control_unit(.instr(instr),
                             .ALUsrcA(ALUsrcA),
                             .ALUsrcB(ALUsrcB),
                             .regWrite(regWrite),
                             .ALUop(ALUop),
                             .memwrite(memwrite),
                             .memread(memread),
                             .branch(branch),
                             .regwback(regwback),
                             .jump(jump),
                             .jalr(jalr));

    data_mem data_memory(.clk(clk), 
                         .address(Y), 
                         .write_data(rdata2), 
                         .funct3(funct3),
                         .memwrite(memwrite),
                         .memread(memread),
                         .read_data(read_data));

    immgen immediate_generation(.instr(instr),
                                .immout(immout));

    
    
endmodule