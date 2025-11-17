`ifndef MY_SUB_SYS_DRIVER_SVH
`define MY_SUB_SYS_DRIVER_SVH

import uvm_pkg::*;
`include "transaction.svh"
`include "sub_sys_if.vh"

class my_sub_sys_driver extends uvm_driver #(my_sub_sys_transaction);
  `uvm_component_utils(my_sub_sys_driver)
  virtual sub_sys_if#(.DIN_WIDTH(DIN_WIDTH),.N(N)) vif;
  bit reset_done;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    reset_done = 0;
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual sub_sys_if#(.DIN_WIDTH(DIN_WIDTH),.N(N)))::get(this, "", "sub_sys_vif", vif)) begin
      `uvm_fatal("DRV", "No virtual interface 'sub_sys_vif' specified")
    end
  endfunction

  task reset_signals();
    vif.din      <= '0;
    vif.wr_fifo  <= 1'b0;
    vif.rd_fifo  <= 1'b0;
    vif.M_minus_one <= N;
  endtask

  task run_phase(uvm_phase phase);
    my_sub_sys_transaction req;
    reset_signals();
    @(posedge vif.sys_clk);
    reset_done = 1;

    forever begin
      `uvm_info("DRV", "waiting for next item...", UVM_LOW)
      seq_item_port.get_next_item(req);
      repeat (req.pre_idle_cycles_sys) begin
        @(posedge vif.sys_clk);
      end
      @(posedge vif.sys_clk);
      vif.din     <= req.din;
      vif.wr_fifo <= req.wr_fifo;
      /*fork //This part for the delay read
        begin : rd_thread
          automatic int rd_delay_sr_local = req.rd_delay_sr;
          @(posedge vif.sr_clk iff (vif.out_fifo_empty == 1'b0));
          repeat (rd_delay_sr_local) @(posedge vif.sr_clk);
          @(posedge vif.sr_clk);
          vif.rd_fifo <= 1'b1;
        end
      join_none*/ //complex logic with read
      vif.rd_fifo = ~vif.out_fifo_empty;
      seq_item_port.item_done();
    end
  endtask

endclass

`endif
