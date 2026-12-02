`timescale 1us / 1ns
module ALU_16B_TB();

reg [15:0] A_tb;
reg [15:0] B_tb;
reg [3:0] ALU_FUN_tb;
reg       clk_tb;
wire      carry_flag_tb;
wire      arith_flag_tb;
wire      logic_flag_tb;
wire      cmp_flag_tb;
wire      shift_flag_tb;
wire [15:0] ALU_out_tb;

ALU_16bit DUT(
.A(A_tb),
.B(B_tb),
.ALU_FUN(ALU_FUN_tb),
.clk(clk_tb),
.carry_flag(carry_flag_tb),
.arith_flag(arith_flag_tb),
.logic_flag(logic_flag_tb),
.CMP_flag(cmp_flag_tb),
.shift_flag(shift_flag_tb),
.ALU_out(ALU_out_tb)
);

wire [3:0] flags;

parameter clk_period = 10;

assign flags = {arith_flag_tb, logic_flag_tb, cmp_flag_tb, shift_flag_tb};

initial
begin
$dumpfile("ALU.vcd");
$dumpvars;

clk_tb = 1'b0;
 
$display("*** TEST CASE 1: Addition Without Carry ***");
       
A_tb = 16'd15;
B_tb = 16'd10;
ALU_FUN_tb = 4'b0000;

#clk_period
 
 if(ALU_out_tb == 16'd25 && carry_flag_tb == 1'b0 && flags == 4'd8)
 $display("Addition Without carry is passed");
 else
 begin
 $display(" Addition without carry failed");
 end
      
 $display("***TEST CASE 2:Addition with carry ***");
A_tb = 16'hfff2;
B_tb = 16'h000f;
ALU_FUN_tb = 4'b0000;

#clk_period
 if(ALU_out_tb == 16'h0001 && carry_flag_tb == 1'b1 && flags == 4'd8)
 $display("Addition with carry is passed");
 else
 begin
 $display("Addition with carry is failed");
 end 
 
 $display("*** TEST CASE 3 : Subtraction without borrow ***");
 
 A_tb = 16'd15;
 B_tb = 16'd10;
 ALU_FUN_tb = 4'b0001;
 
 #clk_period
 if(ALU_out_tb == 16'd5 && carry_flag_tb == 1'b0 && flags == 4'd8)
 $display("Subtraction without borrow is passed");
 else
 begin
 $display("subtraction without borrow is failed");
 end 
 
 $display("*** TEST CASE 4: Subtraction with borrow ***");
 A_tb = 16'd5;
 B_tb = 16'd10;
 ALU_FUN_tb = 4'b0001;
 
 #clk_period
 if(ALU_out_tb == 16'hfffb && carry_flag_tb == 1'b1 && flags == 4'd8)
 $display("subtraction with carry is passed");
 else
 begin
 $display("subtraction with carry is failed");
 end
 
 $display("***TEST CASE 5: multiplication***");
 A_tb = 16'd2;
 B_tb = 16'd5;
 ALU_FUN_tb = 4'b0010;
 
 #clk_period
 if(ALU_out_tb == 16'd10 && flags == 4'd8)
 $display("Multiplicatio is passed");
 else
 $display("Multiplicationn is failed");
 
 $display("*** TEST CASE 6:Division***");
 A_tb = 16'd15;
 B_tb = 16'd10;
 ALU_FUN_tb = 4'b0011;
 
 #clk_period
 if(ALU_out_tb == 16'd1 && flags == 4'd8)
 $display("Division is passed");
 else
 $display("Division is failed");
 
 $display("***TEST CASE 7: ANDING ***");
 A_tb = 16'b1001;
 B_tb = 16'b0011;
 ALU_FUN_tb = 4'b0100;
 
 #clk_period
 if(ALU_out_tb == 16'b0001 && flags == 4'd4)
 $display("Anding is passed");
 else
 $display("Anding is failed");
 
 $display("*** TEST CASE 8 : ORING ***");
 A_tb = 16'b1001;
 B_tb = 16'b0011;
 ALU_FUN_tb = 4'b0110;
 
 #clk_period
 if(ALU_out_tb == 16'b1011 && flags == 4'd4)
 $display("Oring is passed");
 else
 $display("Oring is failed");
 
 $display("***TEST CASE 9 : NANDING ***");
 A_tb = 16'b1001;
 B_tb = 16'b0011;
 ALU_FUN_tb = 4'b0110;
 
 #clk_period
 if(ALU_out_tb == 16'hfffe && flags == 4'd4)
 $display("Nanding is passed");
 else
 $display("Nanding is failed");
 
 $display("***TEST CASE 10 : NORING***");
 A_tb = 16'b1001;
 B_tb  = 16'b0011;
 ALU_FUN_tb = 4'b0111;
 
 #clk_period
 if(ALU_out_tb == 16'hfff4 && flags == 4'd4)
 $display("Noring is passed");
 else
 $display("Noring is failed");
 
 $display("***TEST CASE 11: XORING ***");
 A_tb = 16'b1001;
 B_tb = 16'b0011;
 ALU_FUN_tb = 4'b1001;
 
 #clk_period
 if(ALU_out_tb == 16'b1010 && flags == 4'd4)
 $display("Xoring is passed");
 else
 $display("Xoring is failed");
 
 $display("*** TEST CASE 12 :CMP_EQ ***");
 A_tb = 16'b1001;
 B_tb = 16'b0011;
 ALU_FUN_tb = 4'b1010;
 
 #clk_period
 if(ALU_out_tb == 16'b0000 && flags == 4'd2)
 $display("CMP_GR is passed");
 else
 $display("CMP_GR is failed");
 
 $display("*** TEST CASE 13 : CMP_GR ***");
 A_tb = 16'b1001;
 B_tb = 16'b0011;
 ALU_FUN_tb = 4'b1011;
 
 #clk_period
 if(ALU_out_tb == 16'b0001 && flags == 4'd2)
 $display("CMP_GR is passed");
 else 
 $display("CMP_GR is failed");
 
 $display("*** TEST CASE 15 : CMP_SM ***");
 A_tb = 16'b1001;
 B_tb = 16'b0011;
 ALU_FUN_tb = 4'b1100;
 
 #clk_period
 if(ALU_out_tb == 16'b0000 && flags == 4'd2)
 $display("CMP_SM is passed");
 else 
 $display("CMP_SM is failed");
 
 $display("*** TEST CASE 16 : SFT_L ***");
 A_tb = 16'b1001;
 B_tb = 16'b0011;
 ALU_FUN_tb = 4'b1110;
 
 #clk_period
 if(ALU_out_tb == 16'b10010 && flags == 4'd1)
 $display("SFT_L is passed");
 else
 $display("SFT_L is failed");
 
 $display("*** TEST CASE 18 : N0_FUN ***");
 A_tb = 16'b1001;
 B_tb = 16'b0011;
 ALU_FUN_tb = 4'b1111;
 
 #clk_period
 if(ALU_out_tb == 16'b0000 && flags == 4'd0)
 $display("NO_FUN is passed");
 else
 $display("NO_FUN is failed");
 
 #100 $finish;
 end
 
 // clock generator with 100 khz(10 us)
 always #(clk_period/2) clk_tb = ~clk_tb; 
 
 
endmodule
