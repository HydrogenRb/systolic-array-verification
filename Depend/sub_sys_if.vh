`ifndef SUB_SYS_IF_VH
`define SUB_SYS_IF_VH

`include "sys_arr_pkg.vh"
/* verilator lint_off IMPORTSTAR */
import sys_arr_pkg::*;
/* verilator lint_off IMPORTSTAR */

interface sub_sys_if#(
    parameter int DIN_WIDTH = 8,
    parameter int N         = 4,
    parameter int BUS_WIDTH = 2*DIN_WIDTH*N
    //Do not change them, they will be overwrited by sys_arr_pkg in tb_systolic.sv
)(
  input logic sys_clk,
  input logic sr_clk,
  input logic rst_n
);

    logic [7:0] M_minus_one;
    logic [BUS_WIDTH-1:0] din;
    logic wr_fifo;
    logic rd_fifo;

    logic in_fifo_full;
    logic [BUS_WIDTH-1:0] dout;
    logic out_fifo_empty;

  // add Port for Array
  modport DUT(
    input rst_n, 
    input sys_clk, 
    input sr_clk, 
    input M_minus_one, 
    input din, 
    input wr_fifo, 
    input rd_fifo,
    output in_fifo_full,
    output dout, 
    output out_fifo_empty
  );

  modport DRV(
    output rst_n, 
    input sys_clk, 
    input sr_clk, 
    output M_minus_one, 
    output din, 
    output wr_fifo, 
    output rd_fifo,
    input in_fifo_full,
    input dout, 
    input out_fifo_empty
  );

  modport MON(
    input rst_n, 
    input sys_clk, 
    input sr_clk, 
    input M_minus_one, 
    input din, 
    input wr_fifo, 
    input rd_fifo,
    input in_fifo_full,
    input dout, 
    input out_fifo_empty
  );

endinterface
`endif
