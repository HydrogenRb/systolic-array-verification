`ifndef MY_SUB_SYS_REQ_TRANSACTION_SVH
`define MY_SUB_SYS_REQ_TRANSACTION_SVH

`include "uvm_macros.svh"

import sys_arr_pkg::*;

class my_sub_sys_req_transaction extends uvm_sequence_item;
  bit [DIN_WIDTH-1:0] A [N][N];
  bit [DIN_WIDTH-1:0] B [N][N];
  int ID;
  `uvm_object_utils(my_sub_sys_req_transaction)

  function new(string name = "my_sub_sys_req_transaction");
    super.new(name);
  endfunction

endclass

`endif
