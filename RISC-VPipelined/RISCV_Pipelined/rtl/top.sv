module top (
    input clk, 
    input rst
);

    // Signals in Fetch stage

    wire [31:0] instrF; 
    wire [31:0] pcF;
    wire [31:0] pc_plus4F;

    // Signals in Decode stage

    wire [31:0] instrD;
    wire [31:0] pcD;
    wire [31:0] pc_plus4D;
    wire [31:0] rdata1D;
    wire [31:0] rdata2D;
    wire [6:0] opcodeD    = instrD[6:0]  ;
    wire [2:0] funct3D    = instrD[14:12];
    wire [6:0] funct7D    = instrD[31:25];
    wire [4:0] rs1D       = instrD[19:15];
    wire [4:0] rs2D       = instrD[24:20];
    wire [4:0] rdD        = instrD[11:7] ;
    wire [31:0] immoutD;

    wire [1:0] ALUsrcAD;
    wire ALUsrcBD;
    wire regWriteD;
    wire [1:0] ALUopD;
    wire memwriteD;
    wire memreadD;
    wire branchD;
    wire [1:0] regwbackD;
    wire jumpD;
    wire jalrD;

    wire funct7_5D  = funct7D[5];
    wire opcode_5D  = opcodeD[5]; 
    wire rs1D_used;
    wire rs2D_used;

    // Signals in Execute stage

    wire [31:0] pcE;
    wire [31:0] pc_plus4E;
    wire [31:0] rdata1E;
    wire [31:0] rdata2E;
    wire [4:0] rs1E;       
    wire [4:0] rs2E;       
    wire [4:0] rdE;   
    wire [31:0] immoutE;
    wire [2:0] funct3E;
    wire funct7_5E;
    wire opcode_5E; 

    wire [1:0] ALUsrcAE;
    wire ALUsrcBE;
    wire regWriteE;
    wire [1:0] ALUopE;
    wire memwriteE;
    wire memreadE;
    wire branchE;
    wire branch_takenE;
    wire [1:0] regwbackE;
    wire jumpE;
    wire jalrE;

    wire [31:0] ALUresultE;
    wire Zflag;
    wire [3:0]  ALUcontrolE;
    wire [31:0] jalr_offsetE;
    wire [31:0] A, B;
    wire [31:0] SrcAE;
    wire [31:0] SrcBE;
    wire regwback_0E = regwbackE[0];
    wire [31:0] write_dataE;
    wire ALUresult_0E;

    // Signals in Memory stage

    wire [31:0] pc_plus4M;

    wire regWriteM;
    wire memwriteM;
    wire memreadM;
    wire [4:0] rdM;
    wire [1:0] regwbackM;
    wire [31:0] ALUresultM;
    wire [2:0] funct3M;

    wire [31:0] write_dataM;

    wire [31:0] read_dataM;
    
    // Signals in Writeback stage

    wire [31:0] pc_plus4W;
    wire [31:0] read_dataW;
    wire [31:0] ALUresultW;
    wire [1:0] regwbackW;
    wire regWriteW;
    wire [31:0] resultdataW;
    wire [4:0] rdW;

    // Hazard Unit Signals
    wire StallF;
    wire StallD;
    wire FlushD;
    wire FlushE;
    wire lwstall;
    wire [1:0] ForwardAE;
    wire [1:0] ForwardBE;


    assign write_dataE = SrcBE;

    assign SrcAE = (ForwardAE == 2'b01)? ALUresultM  :
                   (ForwardAE == 2'b10)? resultdataW :
                                         rdata1E     ;

    assign SrcBE = (ForwardBE == 2'b01)? ALUresultM  :
                   (ForwardBE == 2'b10)? resultdataW :
                                         rdata2E     ;

    assign A = (ALUsrcAE == 2'b00)? SrcAE    : 
               (ALUsrcAE == 2'b01)? pcE      : 
               (ALUsrcAE == 2'b10)? 32'b0    :
                                    32'b0    ;

    assign B = (ALUsrcBE)? immoutE : SrcBE;

    assign resultdataW = (regwbackW == 2'b00)?  ALUresultW  :
                         (regwbackW == 2'b01)?  read_dataW  :
                         (regwbackW == 2'b10)?  pc_plus4W   :
                                                32'b0       ;

    assign ALUresult_0E = ALUresultE[0];

    assign branch_takenE = branchE && 
                            ((funct3E == 3'b000 && Zflag)           ||
                            (funct3E == 3'b001 && ~Zflag)           ||
                            (funct3E == 3'b100 && ALUresult_0E)     ||
                            (funct3E == 3'b101 && ~ALUresult_0E)    ||
                            (funct3E == 3'b110 && ALUresult_0E)     || 
                            (funct3E == 3'b111 && ~ALUresult_0E))    ;

    assign jalr_offsetE = SrcAE + immoutE;

    pc program_counter (.clk(clk),
                        .rst(rst), 
                        .StallF(StallF),
                        .branch_takenE(branch_takenE), 
                        .jumpE(jumpE), 
                        .jalrE(jalrE), 
                        .jalr_offsetE(jalr_offsetE), 
                        .immoutE(immoutE),
                        .pcE(pcE), 
                        .pcF(pcF),
                        .pc_plus4F(pc_plus4F));


    imem instruction_memory(.addrF(pcF), 
                            .instrF(instrF));

    IF_ID ifetch_idecode(.clk(clk),
                         .rst(rst),
                         .StallD(StallD),
                         .FlushD(FlushD),
                         .instrF(instrF),
                         .pcF(pcF),
                         .pc_plus4F(pc_plus4F),
                         .instrD(instrD),
                         .pcD(pcD),
                         .pc_plus4D(pc_plus4D));

    regfile register_file(.clk(clk), 
                          .rst(rst), 
                          .regWriteW(regWriteW), 
                          .rs1D(rs1D), 
                          .rs2D(rs2D), 
                          .rdW(rdW), 
                          .WritedataW(resultdataW), 
                          .rdata1D(rdata1D), 
                          .rdata2D(rdata2D));

    ID_EX idecode_execute(.clk(clk), .rst(rst), .FlushE(FlushE), 
                          .pcD(pcD), .pc_plus4D(pc_plus4D), .ALUsrcAD(ALUsrcAD), .ALUsrcBD(ALUsrcBD), .regWriteD(regWriteD), .ALUopD(ALUopD), .memwriteD(memwriteD), .memreadD(memreadD), .branchD(branchD),
                          .regwbackD(regwbackD), .jumpD(jumpD), .jalrD(jalrD), .rdata1D(rdata1D), .rdata2D(rdata2D), .immoutD(immoutD), .rs1D(rs1D), .rs2D(rs2D), .rdD(rdD), .funct3D(funct3D), .funct7_5D(funct7_5D), .opcode_5D(opcode_5D), 
                          .pcE(pcE), .pc_plus4E(pc_plus4E), .ALUsrcAE(ALUsrcAE), .ALUsrcBE(ALUsrcBE), .regWriteE(regWriteE), .ALUopE(ALUopE), .memwriteE(memwriteE), .memreadE(memreadE), .branchE(branchE),
                          .regwbackE(regwbackE), .jumpE(jumpE), .jalrE(jalrE), .rdata1E(rdata1E), .rdata2E(rdata2E), .immoutE(immoutE), .rs1E(rs1E), .rs2E(rs2E), .rdE(rdE), .funct3E(funct3E), .funct7_5E(funct7_5E), .opcode_5E(opcode_5E));

    alu arithmetic_logicuint(.A(A), 
                             .B(B), 
                             .alu_ctrlE(ALUcontrolE), 
                             .Y(ALUresultE), 
                             .Zflag(Zflag)); 

    alu_control alucontrol(.ALUopE(ALUopE), 
                           .funct3E(funct3E), 
                           .funct7_5E(funct7_5E), 
                           .opcode_5E(opcode_5E), 
                           .ALUcontrolE(ALUcontrolE));

    controlunit control_unit(.instrD(instrD),
                             .ALUsrcAD(ALUsrcAD),
                             .ALUsrcBD(ALUsrcBD),
                             .regWriteD(regWriteD),
                             .ALUopD(ALUopD),
                             .memwriteD(memwriteD),
                             .memreadD(memreadD),
                             .branchD(branchD),
                             .regwbackD(regwbackD),
                             .jumpD(jumpD),
                             .jalrD(jalrD),
                             .rs1D_used(rs1D_used),
                             .rs2D_used(rs2D_used));

    EX_MEM execute_memory(.clk(clk),
                          .rst(rst),
                          .regWriteE(regWriteE),
                          .memwriteE(memwriteE),
                          .memreadE(memreadE),
                          .rdE(rdE),
                          .regwbackE(regwbackE),
                          .ALUresultE(ALUresultE),
                          .write_dataE(write_dataE),
                          .pc_plus4E(pc_plus4E),
                          .funct3E(funct3E),
                          .regWriteM(regWriteM),
                          .memwriteM(memwriteM),
                          .memreadM(memreadM),
                          .rdM(rdM),
                          .regwbackM(regwbackM),
                          .ALUresultM(ALUresultM),
                          .write_dataM(write_dataM),
                          .pc_plus4M(pc_plus4M),
                          .funct3M(funct3M));

    data_mem data_memory(.clk(clk), 
                         .addressM(ALUresultM), 
                         .write_dataM(write_dataM), 
                         .funct3M(funct3M),
                         .memwriteM(memwriteM),
                         .memreadM(memreadM),
                         .read_dataM(read_dataM));

    MEM_WB memory_writeback(.clk(clk),
                            .rst(rst),
                            .regWriteM(regWriteM),
                            .regwbackM(regwbackM),
                            .rdM(rdM),
                            .read_dataM(read_dataM),
                            .pc_plus4M(pc_plus4M),
                            .ALUresultM(ALUresultM),
                            .regWriteW(regWriteW),
                            .regwbackW(regwbackW),
                            .rdW(rdW),
                            .read_dataW(read_dataW),
                            .pc_plus4W(pc_plus4W),
                            .ALUresultW(ALUresultW));

    immgen immediate_generation(.instrD(instrD),
                                .immoutD(immoutD));

    hazard_unit hazardunit(.rs1D(rs1D), .rs2D(rs2D), .rs1E(rs1E), .rs2E(rs2E), .rdM(rdM), .rdW(rdW), .rdE(rdE), .rs1D_used(rs1D_used), .rs2D_used(rs2D_used),
                           .regwback_0E(regwback_0E), .regWriteM(regWriteM), .regWriteW(regWriteW), .branch_takenE(branch_takenE), .jumpE(jumpE), .jalrE(jalrE),
                           .StallD(StallD), .StallF(StallF), .FlushD(FlushD), .FlushE(FlushE), .lwstall(lwstall), .ForwardAE(ForwardAE), .ForwardBE(ForwardBE));

    
    
endmodule