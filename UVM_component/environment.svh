`ifndef ENV_SVH
`define ENV_SVH

import uvm_pkg::*;
`include "uvm_macros.svh"
`include "agent.svh"
`include "scoreboard.svh"

class environment extends uvm_env;
  `uvm_component_utils(environment)

  agent agt;
  my_sub_sys_scoreboard score;

  function new(string name = "env", uvm_component parent = null);
		super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    agt = agent::type_id::create("agt", this);
    score = my_sub_sys_scoreboard::type_id::create("score", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    agt.mon.req_ap.connect(score.req_imp);
    agt.mon.rsp_ap.connect(score.rsp_imp);
  endfunction

endclass: environment

`endif