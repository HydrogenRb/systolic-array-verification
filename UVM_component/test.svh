import uvm_pkg::*;
`include "uvm_macros.svh"
`include "environment.svh"
`include "sequence.svh"

class test extends uvm_test;
  `uvm_component_utils(test)

  environment env;
  virtual sub_sys_if ssif;
  my_sub_sys_seq seq;

  function new(string name = "test", uvm_component parent);
    super.new(name, parent);
  endfunction: new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env = environment::type_id::create("env", this);
    seq = my_sub_sys_seq::type_id::create("seq");
  endfunction: build_phase

  task run_phase(uvm_phase phase);
    phase.raise_objection(this, "Starting sequence in main phase");
    $display("%t Starting sequence run_phase", $time);
    seq.start(env.agt.sqr);
    #100ns;
    `uvm_info("test", "end run_phase", UVM_LOW)
    phase.drop_objection(this, "Finished in main phase");
  endtask
endclass: test
