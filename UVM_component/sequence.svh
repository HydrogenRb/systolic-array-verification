`ifndef MY_SUB_SYS_SEQ_SVH
`define MY_SUB_SYS_SEQ_SVH

import uvm_pkg::*;
`include "transaction.svh"

class my_sub_sys_seq extends uvm_sequence #(my_sub_sys_transaction);
  `uvm_object_utils(my_sub_sys_seq)
  rand int unsigned num_items;
  constraint c_num_items {num_items inside {[1:32]};}

  function new(string name = "my_sub_sys_seq");
    super.new(name);
  endfunction

  task body();
    my_sub_sys_transaction tr;
    this.randomize()with{num_items == 20;};
    if (starting_phase != null)
      starting_phase.raise_objection(this);
    for (int i = 0; i < num_items; i++) begin
      tr = my_sub_sys_transaction::type_id::create($sformatf("tr_%0d", i), , get_full_name());
      start_item(tr);
      assert(tr.randomize()with{wr_fifo == 1; pre_idle_cycles_sys == 0; rd_delay_sr == 0;})
        else `uvm_error("SEQ", "randomize my_sub_ss_transaction failed");
      finish_item(tr);
      `uvm_info("SEQ", $sformatf("sent transaction[%0d]: %s", i, tr.convert2string()),UVM_MEDIUM)
    end
    `uvm_info("SEQ", "my_sub_sys_seq finished", UVM_MEDIUM)
    if (starting_phase != null)
      starting_phase.drop_objection(this);
  endtask

endclass

`endif
