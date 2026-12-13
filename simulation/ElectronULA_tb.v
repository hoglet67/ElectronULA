`timescale 1ns / 10ps


module ElectronULA_tb ();
   // Inputs
   reg AIX15 = 1'b0;
   reg IO = 1'b0;
   reg NMIBX = 1'b0;
   reg NMICLEAR = 1'b1;
   reg S16MX = 1'b1;
   reg M0 = 1'b0;
   reg M1 = 1'b0;
   reg M2 = 1'b0;
   reg TST = 1'b0;
   reg PORBX = 1'b1;
   reg S16M13X = 1'b0;

   reg DIX0 = 1'b0;
   reg DIX1 = 1'b0;
   reg DIX2 = 1'b0;
   reg DIX3 = 1'b0;
   reg DIX4 = 1'b0;
   reg DIX5 = 1'b0;
   reg DIX6 = 1'b0;
   reg DIX7 = 1'b0;
   reg VDUHB = 1'b1;
   reg VDULB = 1'b1;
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
      #1000 VDULB = 1'b0;
      #1000 VDULB = 1'b1;
      #1000 {DIX5, DIX4, DIX3, DIX2, DIX1, DIX0} = 6'b011000;
      #1000 VDUHB = 1'b0;
      #1000 VDUHB = 1'b1;
      #70000000 ;
      $finish;

   end

   ElectronULA UUT
     (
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
      .VA14(VA[14]),
      .DIX0(DIX0),
      .DIX1(DIX1),
      .DIX2(DIX2),
      .DIX3(DIX3),
      .DIX4(DIX4),
      .DIX5(DIX5),
      .DIX6(DIX6),
      .DIX7(DIX7),
      .VDUHB(VDUHB),
      .VDULB(VDULB),
      .AIX15(AIX15),
      .IO(IO),
      .NMIBX(NMIBX),
      .NMICLEAR(NMICLEAR),
      .S16MX(S16MX),
      .M0(M0),
      .M1(M1),
      .M2(M2),
      .TST(TST),
      .PORBX(PORBX),
      .S16M13X(S16M13X)
      );
endmodule
