`ifndef MY_SUB_SYS_REP_TRANSACTION_SVH
`define MY_SUB_SYS_REP_TRANSACTION_SVH

`include "uvm_macros.svh"

import sys_arr_pkg::*;
//localparam int BUS_WIDTH = 2*DIN_WIDTH*N;

class my_sub_sys_rsp_transaction extends uvm_sequence_item;
  bit [2*DIN_WIDTH-1:0] C [N][N];
  bit in_fifo_full;
  bit [2*DIN_WIDTH-1:0] dout;
  int ID;
  bit out_fifo_empty;
  
  `uvm_object_utils(my_sub_sys_rsp_transaction)
  
  function new(string name = "my_sub_sys_rsp_transaction");
    super.new(name);
  endfunction

endclass

`endif
