`timescale 1ns / 10ps

`define DELAY_GATE #8
`define DELAY_REG #16

module DLATCH (
  output reg Q,
  output reg NQ,
  input C,
  input D
);
   initial begin
      Q  <= 1'b0;
      NQ <= 1'b1;
   end
   always @(C or D) begin
      if (!C) begin
         Q  <= `DELAY_REG D;
         NQ <= `DELAY_REG !D;
      end
   end
endmodule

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
      Q  <= `DELAY_REG D;
      NQ <= `DELAY_REG !D;
   end
endmodule

module DDFF (
  output reg Q,
  output reg NQ,
  input C,
  input D1,
  input D2
);
   wire D = D1 | D2;
   initial begin
      Q  <= 1'b0;
      NQ <= 1'b1;
   end
   always @(negedge C) begin
      Q  <= `DELAY_REG D;
      NQ <= `DELAY_REG !D;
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
         Q  <= `DELAY_REG 1'b0;
         NQ <= `DELAY_REG 1'b1;
      end else begin
         Q  <= `DELAY_REG D;
         NQ <= `DELAY_REG ~D;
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
      Q  <= `DELAY_REG NQ;
      NQ <= `DELAY_REG Q;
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
         Q  <= `DELAY_REG 1'b0;
         NQ <= `DELAY_REG 1'b1;
      end else begin
         Q  <= `DELAY_REG NQ;
         NQ <= `DELAY_REG Q;
      end
   end
endmodule

module TFFRS (
  output reg Q,
  output reg NQ,
  input T,
  input R,
  input S
);
   initial begin
      Q  <= 1'b0;
      NQ <= 1'b1;
   end
   always @(negedge T or posedge R or posedge S) begin
      if (S) begin
         Q  <= `DELAY_REG 1'b1;
         NQ <= `DELAY_REG 1'b0;
      end else if (R) begin
         Q  <= `DELAY_REG 1'b0;
         NQ <= `DELAY_REG 1'b1;
      end else begin
         Q  <= `DELAY_REG NQ;
         NQ <= `DELAY_REG Q;
      end
   end
endmodule

module TFFRSS (
  output reg Q,
  output reg NQ,
  input T,
  input R,
  input S1,
  input S2
);
   initial begin
      Q  <= 1'b0;
      NQ <= 1'b1;
   end
   always @(negedge T or posedge R or posedge S1 or posedge S2) begin
      if (S1 | S2) begin
         Q  <= `DELAY_REG 1'b1;
         NQ <= `DELAY_REG 1'b0;
      end else if (R) begin
         Q  <= `DELAY_REG 1'b0;
         NQ <= `DELAY_REG 1'b1;
      end else begin
         Q  <= `DELAY_REG NQ;
         NQ <= `DELAY_REG Q;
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
         Q  <= `DELAY_REG 1'b0;
         NQ <= `DELAY_REG 1'b1;
      end else begin
         Q  <= `DELAY_REG NQ;
         NQ <= `DELAY_REG Q;
      end
   end
endmodule

module INV (
  output O,
  input I
);
   assign `DELAY_GATE O = ~I;
endmodule

module NOR2 (
  output O,
  input I1,
  input I2
);
   assign `DELAY_GATE O = ~(I1 | I2);
endmodule

module NOR3 (
  output O,
  input I1,
  input I2,
  input I3
);
   assign `DELAY_GATE O = ~(I1 | I2 | I3);
endmodule

module NOR4 (
  output O,
  input I1,
  input I2,
  input I3,
  input I4
);
   assign `DELAY_GATE O = ~(I1 | I2 | I3 | I4);
endmodule

module NOR5 (
  output O,
  input I1,
  input I2,
  input I3,
  input I4,
  input I5
);
   assign `DELAY_GATE O = ~(I1 | I2 | I3 | I4 | I5);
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
   assign `DELAY_GATE O = ~(I1 | I2 | I3 | I4 | I5 | I6);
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
   assign `DELAY_GATE O = ~(I1 | I2 | I3 | I4 | I5 | I6 | I7);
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
   assign `DELAY_GATE O = ~(I1 | I2 | I3 | I4 | I5 | I6 | I7 | I7 | I8);
endmodule
