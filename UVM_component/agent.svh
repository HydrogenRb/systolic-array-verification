import uvm_pkg::*;
`include "uvm_macros.svh"
`include "sequencer.svh"
`include "driver.svh"
`include "monitor.svh"

class agent extends uvm_agent;
  `uvm_component_utils(agent)
  my_sub_sys_sequencer sqr;
  my_sub_sys_driver drv;
  my_sub_sys_monitor mon;

  function new(string name, uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual function void build_phase(uvm_phase phase);
    sqr = my_sub_sys_sequencer::type_id::create("sqr", this);
    drv = my_sub_sys_driver::type_id::create("drv", this);
    mon = my_sub_sys_monitor::type_id::create("mon", this);
  endfunction

  virtual function void connect_phase(uvm_phase phase);
    drv.seq_item_port.connect(sqr.seq_item_export);
  endfunction

endclass: agent
