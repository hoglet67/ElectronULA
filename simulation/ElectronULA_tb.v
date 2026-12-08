`timescale 1ns / 10ps


module ElectronULA_tb ();
   reg GMODE = 1'b0;
   reg S16MX = 1'b1;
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
      .S16MX(S16MX),
      .GMODE(GMODE),
      .TST(TST)
      );
endmodule
