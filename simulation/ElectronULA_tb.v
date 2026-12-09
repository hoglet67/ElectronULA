`timescale 1ns / 10ps


module ElectronULA_tb ();
   reg AIX15 = 1'b0;
   reg IO = 1'b0;
   reg NMIBX = 1'b1;
   reg NMICLEAR = 1'b0;
   reg S16MX = 1'b1;
   reg M0 = 1'b0;
   reg M1 = 1'b0;
   reg M2 = 1'b0;
   reg TST = 1'b0;

   always
     #31.25 S16MX = ~S16MX;

   initial begin
      $dumpvars();
      #50000000 ;
      $finish;

   end

   ElectronULA UUT
     (
      .AIX15(AIX15),
      .IO(IO),
      .NMIBX(NMIBX),
      .NMICLEAR(NMICLEAR),
      .S16MX(S16MX),
      .M0(M0),
      .M1(M1),
      .M2(M2),
      .TST(TST)
      );
endmodule
