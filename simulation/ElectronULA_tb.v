`timescale 1ns / 10ps


module ElectronULA_tb ();
   reg GMODE = 1'b0;
   reg M2 = 1'b1;
   reg TST = 1'b0;
   reg _1M = 1'b1;



   always
     #500 _1M = ~_1M;

   always
     #1000 M2 = ~M2;

   initial begin
      $dumpvars();
      #50000000 ;
      $finish;

   end

   ElectronULA UUT
     (
      ._1M(_1M),
      .GMODE(GMODE),
      .M2(M2),
      .TST(TST)
      );
endmodule
