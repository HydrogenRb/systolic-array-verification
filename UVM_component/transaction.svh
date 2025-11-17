`ifndef MY_SUB_SYS_TRANSACTION_SVH
`define MY_SUB_SYS_TRANSACTION_SVH

`include "uvm_macros.svh"
import sys_arr_pkg::*;
localparam int BUS_WIDTH = 2*DIN_WIDTH*N;

class my_sub_sys_transaction extends uvm_sequence_item;
  rand bit [BUS_WIDTH-1:0] din;
  rand bit wr_fifo;
  rand int unsigned pre_idle_cycles_sys;
  rand int unsigned rd_delay_sr;
  
  constraint c_wr_fifo {
    wr_fifo == 1'b1;
  }
  constraint c_pre_idle {
    pre_idle_cycles_sys inside {[0:16]}; //halt between 2 matrixs
  }
  constraint c_rd_delay {
    rd_delay_sr inside {[0:6]};
  }

  `uvm_object_utils_begin(my_sub_sys_transaction)
    `uvm_field_int(din,                UVM_ALL_ON)
    `uvm_field_int(wr_fifo,            UVM_ALL_ON)
    `uvm_field_int(pre_idle_cycles_sys,UVM_ALL_ON)
    `uvm_field_int(rd_delay_sr,        UVM_ALL_ON)
  `uvm_object_utils_end

  function new(string name = "my_sub_sys_transaction");
    super.new(name);
  endfunction
endclass

`endif
