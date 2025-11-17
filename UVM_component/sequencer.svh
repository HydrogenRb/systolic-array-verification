`ifndef MY_SUB_SYS_SEQUENCER_SVH
`define MY_SUB_SYS_SEQUENCER_SVH

import uvm_pkg::*;
`include "transaction.svh"

class my_sub_sys_sequencer extends uvm_sequencer #(my_sub_sys_transaction);
  `uvm_component_utils(my_sub_sys_sequencer)

  function new(string name = "my_sub_sys_sequencer",
               uvm_component parent = null);
    super.new(name, parent);
  endfunction

endclass

`endif
