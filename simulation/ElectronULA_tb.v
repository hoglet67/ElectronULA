`timescale 1ns / 10ps


module ElectronULA_tb ();
   // Inputs
   reg [15:0] AIX = 16'b0;
   reg DIX0 = 1'b0;
   reg DIX1 = 1'b0;
   reg DIX2 = 1'b0;
   reg DIX3 = 1'b0;
   reg DIX4 = 1'b0;
   reg DIX5 = 1'b0;
   reg DIX6 = 1'b0;
   reg DIX7 = 1'b0;
   reg M0 = 1'b0;
   reg M1 = 1'b0;
   reg M2 = 1'b0;
   reg NMIBX = 1'b0;
   reg NMICLEAR = 1'b1;
   reg PORBX = 1'b1;
   reg RWB = 1'b1;
   reg S16MX = 1'b1;
   reg S16M13X = 1'b0;
   reg TST = 1'b0;
   // Outputs
   wire [14:0] VA;

   always
     #31.25 S16MX = ~S16MX;

   initial begin
      $dumpvars();
      // set screen start address to 3000 hex
      // 0011 0000 0000 0000
      // .HHH HHHL LL.. ....

      #1000 {DIX7, DIX6, DIX5} = 3'b000;
      AIX = 16'hFE02;
      #1000 RWB = 1'b0;
      #1000 RWB = 1'b1;
      #1000 {DIX5, DIX4, DIX3, DIX2, DIX1, DIX0} = 6'b011000;
      AIX = 16'hFE03;
      #1000 RWB = 1'b0;
      #1000 RWB = 1'b1;
      #70000000 ;
      $finish;

   end

   ElectronULA UUT
     (
             .AIX0(AIX[0]),
             .AIX1(AIX[1]),
             .AIX2(AIX[2]),
             .AIX3(AIX[3]),
             .AIX4(AIX[4]),
             .AIX5(AIX[5]),
             .AIX6(AIX[6]),
             .AIX7(AIX[7]),
             .AIX8(AIX[8]),
             .AIX9(AIX[9]),
             .AIX10(AIX[10]),
             .AIX11(AIX[11]),
             .AIX12(AIX[12]),
             .AIX13(AIX[13]),
             .AIX14(AIX[14]),
             .AIX15(AIX[15]),
             .DIX0(DIX0),
             .DIX1(DIX1),
             .DIX2(DIX2),
             .DIX3(DIX3),
             .DIX4(DIX4),
             .DIX5(DIX5),
             .DIX6(DIX6),
             .DIX7(DIX7),
             .M0(M0),
             .M1(M1),
             .M2(M2),
             .NMIBX(NMIBX),
             .NMICLEAR(NMICLEAR),
             .PORBX(PORBX),
             .RWB(RWB),
             .S16M13X(S16M13X),
             .S16MX(S16MX),
             .TST(TST),
             .VA0(VA[0]),
             .VA1(VA[1]),
             .VA2(VA[2]),
             .VA3(VA[3]),
             .VA4(VA[4]),
             .VA5(VA[5]),
             .VA6(VA[6]),
             .VA7(VA[7]),
             .VA8(VA[8]),
             .VA9(VA[9]),
             .VA10(VA[10]),
             .VA11(VA[11]),
             .VA12(VA[12]),
             .VA13(VA[13]),
             .VA14(VA[14])
      );
endmodule
