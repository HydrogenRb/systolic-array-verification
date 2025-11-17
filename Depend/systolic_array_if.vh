`ifndef SYSTOLIC_ARRAY_IF_VH
`define SYSTOLIC_ARRAY_IF_VH

`include "sys_arr_pkg.vh"
/* verilator lint_off IMPORTSTAR */
import sys_arr_pkg::*;
/* verilator lint_off IMPORTSTAR */

interface systolic_array_if #(
  parameter int DIN_WIDTH = 8,
  parameter int N         = 4
)(
  input  logic clk,
  input  logic rst_n
);

  logic [2*DIN_WIDTH-1:0] c_din [0:N-1];
  logic [DIN_WIDTH-1:0] a_din [0:N-1];
  logic [DIN_WIDTH-1:0] b_din [0:N-1];
  logic in_valid;

  logic [2*DIN_WIDTH-1:0] c_dout [0:N-1];
  logic out_valid;

  modport DUT (
    input clk,
    input rst_n,
    input c_din,
    input a_din,
    input b_din,
    input in_valid,
    output c_dout,
    output out_valid
  );

  modport DRV (
    input clk,
    output rst_n,
    output c_din,
    output a_din,
    output b_din,
    output in_valid,
    input  c_dout,
    input  out_valid
  );

  modport MON (
    input clk,
    input rst_n,
    input c_din,
    input a_din,
    input b_din,
    input in_valid,
    input c_dout,
    input out_valid
  );

endinterface : systolic_array_if

`endif
