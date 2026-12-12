`default_nettype none
module processor( input         clk, reset,
                  output [31:0] PC,
                  input  [31:0] instruction,
                  output        WE,
                  output [31:0] address_to_mem,
                  output [31:0] data_to_mem,
                  input  [31:0] data_from_mem
                );
    wire[31:0] branchtarget, pcplus4, pcn;
    wire branchoutcome;
    assign branchoutcome = (branchjalx | (branchbeq & zero));
    mux2_1 pcn12312312asff(pcplus4, branchtarget, branchoutcome, pcn);

    clockos clockotus(pcn, clk, reset, PC);
    wire branchbeq, branchjal, branchjalr, regwrite, memtoreg, memwrite, alusrc;
    wire[2:0] alucontrol, immcontrol;
    control_unit unitos(instruction, branchbeq, branchjal, branchjalr, regwrite,memtoreg, memwrite, alusrc, alucontrol, immcontrol);
    wire[31:0] res, rs1, rs2;
    sr idkwhatthisis(instruction[19:15], instruction[24:20], instruction[11:7], clk, regwrite, res, rs1, rs2);
    wire[31:0] immop;
    imm_decode imm(instruction, immcontrol, immop);
    wire[31:0] srcb;
    mux2_1 beforealu(rs2, immop, alusrc, srcb);
    wire zero;
    alu32 mainalu(rs1, srcb, alucontrol, zero, address_to_mem);
    wire[31:0] randomwireafterplus;
    assign randomwireafterplus = PC + immop;
    assign pcplus4 = PC + 4;
    mux2_1 afteralu1(randomwireafterplus,address_to_mem,branchjalr, branchtarget);
    wire branchjalx;
    assign branchjalx = branchjal | branchjalr;
    assign data_to_mem = rs2;
    assign WE = memwrite;
    wire[31:0] anotherrandomwire;
    mux2_1 afteralu2(address_to_mem, pcplus4, branchjalx, anotherrandomwire);
    mux2_1 afterdatamem(anotherrandomwire, data_from_mem, memtoreg, res);



endmodule

//... add new modules here ...

module mux2_1(input [31:0] a, b, input select,
                 output reg [31:0] y);

  always@(*)
  if(select == 0) y = a;
  else y = b;
endmodule


module control_unit (input [31:0] instruction,
                    output reg branchbeq, branchjal, branchjalr, regwrite, memtoreg, memwrite, alusrc, 
                    output reg [2:0] alucontrol, immcontrol
                    );
    //
    // alu control codes: 0+ 1- 2and 3srl 4add_v 5avg_v 6smaller
    //imm control : 0i 1s 2r 3b 4j
    //
    //
    //
    //
    //
    always@(*) begin
    if (instruction[6:0] == 7'b0110011 && instruction[14:12] == 3'b000 && instruction[31:25] == 7'b0000000) begin //add
        branchbeq  = 0;
        branchjal  = 0;
        branchjalr = 0;
        regwrite   = 1;
        memtoreg   = 0;
        memwrite   = 0;
        alusrc     = 0;
        alucontrol = 0;
        immcontrol = 2;
    end
    if (instruction[6:0] == 7'b0010011 && instruction[14:12] == 3'b000) begin //addi
        branchbeq  = 0;
        branchjal  = 0;
        branchjalr = 0;
        regwrite   = 1;
        memtoreg   = 0;
        memwrite   = 0;
        alusrc     = 1;
        alucontrol = 0;
        immcontrol = 0;
    end
    if (instruction[6:0] == 7'b0110011 && instruction[14:12] == 3'b111 && instruction[31:25] == 7'b0000000) begin //and
        branchbeq  = 0;
        branchjal  = 0;
        branchjalr = 0;
        regwrite   = 1;
        memtoreg   = 0;
        memwrite   = 0;
        alusrc     = 0;
        alucontrol = 2;
        immcontrol = 2;
    end
    if (instruction[6:0] == 7'b0110011 && instruction[14:12] == 3'b000 && instruction[31:25] == 7'b0100000) begin //sub
        branchbeq  = 0;
        branchjal  = 0;
        branchjalr = 0;
        regwrite   = 1;
        memtoreg   = 0;
        memwrite   = 0;
        alusrc     = 0;
        alucontrol = 1;
        immcontrol = 2;
    end
    if (instruction[6:0] == 7'b0110011 && instruction[14:12] == 3'b101 && instruction[31:25] == 7'b0000000) begin //srl
        branchbeq  = 0;
        branchjal  = 0;
        branchjalr = 0;
        regwrite   = 1;
        memtoreg   = 0;
        memwrite   = 0;
        alusrc     = 0;
        alucontrol = 3;
        immcontrol = 2;
    end
    if (instruction[6:0] == 7'b1100011 && instruction[14:12] == 3'b000) begin //beq
        branchbeq  = 1;
        branchjal  = 0;
        branchjalr = 0;
        regwrite   = 0;
        memtoreg   = 0;
        memwrite   = 0;
        alusrc     = 0;
        alucontrol = 1;
        immcontrol = 3;
    end
    if (instruction[6:0] == 7'b1100011 && instruction[14:12] == 3'b100) begin //blt
        branchbeq  = 1;
        branchjal  = 0;
        branchjalr = 0;
        regwrite   = 0;
        memtoreg   = 0;
        memwrite   = 0;
        alusrc     = 0;
        alucontrol = 6;
        immcontrol = 3;
    end
    if (instruction[6:0] == 7'b0000011 && instruction[14:12] == 3'b010) begin //lw
        branchbeq  = 0;
        branchjal  = 0;
        branchjalr = 0;
        regwrite   = 1;
        memtoreg   = 1;
        memwrite   = 0;
        alusrc     = 1;
        alucontrol = 0;
        immcontrol = 0;
    end
    if (instruction[6:0] == 7'b0100011 && instruction[14:12] == 3'b010) begin //sw
        branchbeq  = 0;
        branchjal  = 0;
        branchjalr = 0;
        regwrite   = 0;
        memtoreg   = 1;
        memwrite   = 1;
        alusrc     = 1;
        alucontrol = 0;
        immcontrol = 1;
    end
    if (instruction[6:0] == 7'b1101111) begin //jal
        branchbeq  = 0;
        branchjal  = 1;
        branchjalr = 0;
        regwrite   = 1;
        memtoreg   = 0;
        memwrite   = 0;
        alusrc     = 0;
        alucontrol = 0;
        immcontrol = 4;
    end
    if (instruction[6:0] == 7'b1100111 && instruction[14:12] == 3'b000) begin //jalr
        branchbeq  = 0;
        branchjal  = 0;
        branchjalr = 1;
        regwrite   = 1;
        memtoreg   = 0;
        memwrite   = 0;
        alusrc     = 1;
        alucontrol = 0;
        immcontrol = 0;
    end
    if (instruction[6:0] == 7'b0001011 && instruction[14:12] == 3'b000 && instruction[31:25] == 7'b0000000) begin //add_v
        branchbeq  = 0;
        branchjal  = 0;
        branchjalr = 0;
        regwrite   = 1;
        memtoreg   = 0;
        memwrite   = 0;
        alusrc     = 0;
        alucontrol = 4;
        immcontrol = 2;
    end
    if (instruction[6:0] == 7'b0001011 && instruction[14:12] == 3'b001 && instruction[31:25] == 7'b0000000) begin //avg_v
        branchbeq  = 0;
        branchjal  = 0;
        branchjalr = 0;
        regwrite   = 1;
        memtoreg   = 0;
        memwrite   = 0;
        alusrc     = 0;
        alucontrol = 5;
        immcontrol = 2;
    end
    end
endmodule


module sr(input [4:0] a1, a2, a3, input clock, we3, input [31:0] wd3, 
          output reg [31:0] rd1, rd2);
    
    reg [31:0] rf[31:0];


    always@(*) begin
        if (a1 == 0) rd1 = 0;
        else rd1 = rf[a1];
    end
    always@(*) begin
        if (a2 == 0) rd2 = 0;
        else rd2 = rf[a2];

    end

    always@(posedge clock) begin
        if (we3) begin
            rf[a3] <= wd3;
        end
    end 

endmodule

module imm_decode (input [31:0] idk, input [2:0] immcontrol,
                   output reg signed [31:0] immop);
    //imm control : 0i 1s 2r 3b 4j 
    always@(*) begin
    if(immcontrol == 0) begin
        immop[10:0] = idk[30:20];
        immop[31:11] = {21{idk[31]}};
    end
    if(immcontrol == 1) begin
        immop[0] = idk[7];
        immop[4:1] = idk[11:8];
        immop[10:5] = idk[30:25];
        immop[31:11] = {21{idk[31]}};

    end
    if(immcontrol == 2) begin
        immop = 0;
    end
    if(immcontrol == 3) begin
        immop[0] = 0;
        immop[4:1] = idk[11:8];
        immop[10:5] = idk[30:25];
        immop[11] = idk[7];
        immop[31:12] = {20{idk[31]}};
    end
    if(immcontrol == 4) begin
        immop[0] = 0;
        immop[4:1] = idk[24:21];
        immop[10:5] = idk[30:25];
        immop[11] = idk[20];
        immop[19:12] = idk [19:12];
        immop[31:20] = {12{idk[31]}};
    end
    end

endmodule


module alu32(input signed [31:0] a, b, input[2:0] control, output reg zero, output reg signed [31:0] result);

    always@(*) begin
    if(control == 0) result = a+b;
    else if(control == 1) result = a-b;
    else if(control == 2) result = a & b;
    else if(control == 3) result = $unsigned(a) >> b;
    else if(control == 4) begin
        result[7:0]   = a[7:0]   + b[7:0];
        result[15:8]  = a[15:8]  + b[15:8];
        result[23:16] = a[23:16] + b[23:16];
        result[31:24] = a[31:24] + b[31:24]; 
    end
    else if(control == 5) begin
        result[7:0]   = (a[7:0]   + b[7:0]) >> 1;
        result[15:8]  = (a[15:8]  + b[15:8]) >> 1;
        result[23:16] = (a[23:16] + b[23:16]) >> 1;
        result[31:24] = (a[31:24] + b[31:24]) >> 1;
    end
    else if(control == 6) begin
        if (a < b) result = 0;
        else result = 1;
    end
    if (result == 0) zero = 1;
    else zero = 0;
    end

endmodule

module clockos(input [31:0] inputos, input clock, reset, output reg [31:0] outputos); 
    always@(posedge clock or posedge reset) begin
        if (reset == 0) outputos <= inputos;
        else outputos <= 0;
    end

endmodule
`default_nettype wire