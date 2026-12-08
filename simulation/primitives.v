`timescale 1ns / 10ps

`define DELAY #10

module DFF (
  output reg Q,
  output reg NQ,
  input C,
  input D
);
   initial begin
      Q  <= 1'b0;
      NQ <= 1'b1;
   end
   always @(negedge C) begin
      Q  <= `DELAY D;
      NQ <= `DELAY !D;
   end
endmodule

module DFFR (
  output reg Q,
  output reg NQ,
  input C,
  input D,
  input R
);
   initial begin
      Q  <= 1'b0;
      NQ <= 1'b1;
   end
   always @(negedge C or posedge R) begin
      if (R) begin
         Q  <= `DELAY 1'b0;
         NQ <= `DELAY 1'b1;
      end else begin
         Q  <= `DELAY D;
         NQ <= `DELAY ~D;
      end
   end
endmodule

module TFF (
  output reg Q,
  output reg NQ,
  input T
);
   initial begin
      Q  <= 1'b0;
      NQ <= 1'b1;
   end
   always @(negedge T) begin
      Q  <= `DELAY NQ;
      NQ <= `DELAY Q;
   end
endmodule

module TFFR (
  output reg Q,
  output reg NQ,
  input T,
  input R
);
   initial begin
      Q  <= 1'b0;
      NQ <= 1'b1;
   end
   always @(negedge T or posedge R) begin
      if (R) begin
         Q  <= `DELAY 1'b0;
         NQ <= `DELAY 1'b1;
      end else begin
         Q  <= `DELAY NQ;
         NQ <= `DELAY Q;
      end
   end
endmodule

module TFFRR (
  output reg Q,
  output reg NQ,
  input T,
  input R1,
  input R2
);
   initial begin
      Q  <= 1'b0;
      NQ <= 1'b1;
   end
   always @(negedge T or posedge R1 or posedge R2) begin
      if (R1 || R2) begin
         Q  <= `DELAY 1'b0;
         NQ <= `DELAY 1'b1;
      end else begin
         Q  <= `DELAY NQ;
         NQ <= `DELAY Q;
      end
   end
endmodule

module INV (
  output O,
  input I
);
   assign `DELAY O = ~I;
endmodule

module NOR2 (
  output O,
  input I1,
  input I2
);
   assign `DELAY O = ~(I1 | I2);
endmodule

module NOR3 (
  output O,
  input I1,
  input I2,
  input I3
);
   assign `DELAY O = ~(I1 | I2 | I3);
endmodule

module NOR4 (
  output O,
  input I1,
  input I2,
  input I3,
  input I4
);
   assign `DELAY O = ~(I1 | I2 | I3 | I4);
endmodule

module NOR5 (
  output O,
  input I1,
  input I2,
  input I3,
  input I4,
  input I5
);
   assign `DELAY O = ~(I1 | I2 | I3 | I4 | I5);
endmodule

module NOR6 (
  output O,
  input I1,
  input I2,
  input I3,
  input I4,
  input I5,
  input I6
);
   assign `DELAY O = ~(I1 | I2 | I3 | I4 | I5 | I6);
endmodule

module NOR7 (
  output O,
  input I1,
  input I2,
  input I3,
  input I4,
  input I5,
  input I6,
  input I7
);
   assign `DELAY O = ~(I1 | I2 | I3 | I4 | I5 | I6 | I7);
endmodule

module NOR8 (
  output O,
  input I1,
  input I2,
  input I3,
  input I4,
  input I5,
  input I6,
  input I7,
  input I8
);
   assign `DELAY O = ~(I1 | I2 | I3 | I4 | I5 | I6 | I7 | I7 | I8);
endmodule
