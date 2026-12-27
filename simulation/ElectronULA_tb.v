`timescale 1ns / 10ps


module ElectronULA_tb ();
   // Inputs
   reg [15:0]  AIX = 16'b0;
   reg [7:0]   DIX = 8'b0;
   reg [3:0]   IRAM = 4'b1111;
   reg [3:0]   KB = 4'b1111;
   reg         NMIBX = 1'b1;
   reg         PORBX = 1'b1;
   reg         RWB = 1'b1;
   reg         S16MX = 1'b1;
   reg         S16M13X = 1'b0;
   // Outputs
   wire [14:0] VA;
   wire        RED;
   wire        GREEN;
   wire        BLUE;
   wire        RASB;
   wire        CASB;
   wire        RWEB;
   wire [7:0]  RA;
   wire [3:0]  ORAM;
   wire        IRQB;
   wire        CAPSLOCK;
   wire        ROM0B;
   wire        POEB;

   always
     #31.25 S16MX = ~S16MX;

   initial begin
      $dumpvars();
      // set screen start address to 3000 hex
      // 0011 0000 0000 0000
      // .HHH HHHL LL.. ....

      #1000 DIX = 8'h00;
      AIX = 16'hFE02;
      #1000 RWB = 1'b0;
      #1000 RWB = 1'b1;

      #1000 DIX = 8'h18;
      AIX = 16'hFE03;
      #1000 RWB = 1'b0;
      #1000 RWB = 1'b1;

      #1000 DIX = 8'hB0; // Mode 6
      AIX = 16'hFE07;
      #1000 RWB = 1'b0;
      #1000 RWB = 1'b1;

      #1000 DIX = 8'h11;
      AIX = 16'hFE08;
      #1000 RWB = 1'b0;
      #1000 RWB = 1'b1;

      #1000 DIX = 8'h11;
      AIX = 16'hFE09;
      #1000 RWB = 1'b0;
      #1000 RWB = 1'b1;

      #1000 DIX = 8'h00;
      AIX = 16'hFE0A;
      #1000 RWB = 1'b0;
      #1000 RWB = 1'b1;

      #1000 DIX = 8'h00;
      AIX = 16'hFE0B;
      #1000 RWB = 1'b0;
      #1000 RWB = 1'b1;

      #1000 DIX = 8'h00;
      AIX = 16'hFE0C;
      #1000 RWB = 1'b0;
      #1000 RWB = 1'b1;

      #1000 DIX = 8'h00;
      AIX = 16'hFE0D;
      #1000 RWB = 1'b0;
      #1000 RWB = 1'b1;

      #1000 DIX = 8'h00;
      AIX = 16'hFE0E;
      #1000 RWB = 1'b0;
      #1000 RWB = 1'b1;

      #1000 DIX = 8'h00;
      AIX = 16'hFE0F;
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
      .BLUE(BLUE),
      .CAPSLOCK(CAPSLOCK),
      .CASB(CASB),
      .DIX0(DIX[0]),
      .DIX1(DIX[1]),
      .DIX2(DIX[2]),
      .DIX3(DIX[3]),
      .DIX4(DIX[4]),
      .DIX5(DIX[5]),
      .DIX6(DIX[6]),
      .DIX7(DIX[7]),
      .GREEN(GREEN),
      .IRAM0(IRAM[0]),
      .IRAM1(IRAM[1]),
      .IRAM2(IRAM[2]),
      .IRAM3(IRAM[3]),
      .IRQB(IRQB),
      .KB0(KB[0]),
      .KB1(KB[1]),
      .KB2(KB[2]),
      .KB3(KB[3]),
      .NMIBX(NMIBX),
      .ORAM0(ORAM[0]),
      .ORAM1(ORAM[1]),
      .ORAM2(ORAM[2]),
      .ORAM3(ORAM[3]),
      .POEB(POEB),
      .PORBX(PORBX),
      .RA0(RA[0]),
      .RA1(RA[1]),
      .RA2(RA[2]),
      .RA3(RA[3]),
      .RA4(RA[4]),
      .RA5(RA[5]),
      .RA6(RA[6]),
      .RA7(RA[7]),
      .RASB(RASB),
      .RED(RED),
      .ROM0B(ROM0B),
      .RWB(RWB),
      .RWEB(RWEB),
      .S16M13X(S16M13X),
      .S16MX(S16MX),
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
