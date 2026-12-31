`timescale 1ns / 10ps

`define DELAY_CAS #85
`define DELAY_HOLD #50

module DRAM (
  input RASB,
  input CASB,
  input RWEB,
  input [7:0] RA,
  input [3:0] DIN,
  output reg [3:0] DOUT
);

   integer     i;
   reg [3:0]  mem[0 : 65535];
   reg [7:0]  row;
   reg [7:0]  col;

   initial begin
      for (i = 0; i < 65536; i = i + 1) begin
         mem[i] = 4'b0;
      end
   end

   always @(negedge RASB) begin
      row = RA;
   end

   always @(CASB) begin

      if (!CASB) begin
         col = RA;
      end

      if (RWEB) begin
         // read
         if (!CASB) begin
            DOUT = `DELAY_CAS mem[{row, col}];
         end else begin
            DOUT = `DELAY_HOLD 4'bZZZZ;
         end
      end else begin
         // write
         if (!CASB) begin
            mem[{row, col}] = DIN;
            $display("write: time %t: %h,%h=%h", $time, row, col, DIN);
         end
      end
   end

endmodule // DRAM
