`ifndef MY_SUB_SYS_MONITOR_SVH
`define MY_SUB_SYS_MONITOR_SVH

import uvm_pkg::*;
import sys_arr_pkg::*;
`include "uvm_macros.svh"
`include "rsp_transaction.svh"
`include "req_transaction.svh"

`include "sub_sys_if.vh"

class my_sub_sys_monitor extends uvm_monitor;
  `uvm_component_utils(my_sub_sys_monitor)

  virtual sub_sys_if#(.DIN_WIDTH(DIN_WIDTH),.N(N)) vif;

  uvm_analysis_port#(my_sub_sys_req_transaction) req_ap;
  uvm_analysis_port#(my_sub_sys_rsp_transaction) rsp_ap;
  int req_id, rsp_id;

  function new(string name, uvm_component parent = null);
    super.new(name, parent);
    req_ap = new("req_ap", this);
    rsp_ap = new("rsp_ap", this);
    req_id = 0;
    rsp_id = 0;
  endfunction: new

  virtual function void build_phase(uvm_phase phase);
    if (!uvm_config_db#(virtual sub_sys_if#(.DIN_WIDTH(DIN_WIDTH),.N(N)))::get(this, "", "sub_sys_vif", vif)) begin
      `uvm_fatal("my_sub_sys_monitor", "No virtual interface specified for this monitor instance")
    end
  endfunction

  virtual task run_phase(uvm_phase phase);
    super.run_phase(phase);
    fork
      output_monitor();
      input_monitor();
    join
  endtask

  task output_monitor();
    forever begin
      my_sub_sys_req_transaction req_tr;
      my_sub_sys_rsp_transaction rsp_tr;
      int unsigned M;
      int beat_cnt;
      int row_idx;
      int col_idx;
      int row_c;
      int col_c;
      req_tr = my_sub_sys_req_transaction::type_id::create("req_tr", this);
      rsp_tr = my_sub_sys_rsp_transaction::type_id::create("rsp_tr", this);

      @(posedge vif.sys_clk);
      #COMB_DELAY;

      rsp_tr.in_fifo_full  = vif.in_fifo_full;

      row_c = 0;
      col_c = 0;
      rsp_tr.ID = rsp_id++;
      while (row_c < N) begin
        @(posedge vif.sys_clk);
        if (vif.rd_fifo && !vif.out_fifo_empty) begin
          for(int i = 0; i < N; i ++) begin
            rsp_tr.C[row_c][i] = vif.dout[2*DIN_WIDTH*i +: 2*DIN_WIDTH];
          end
          row_c++;
        end
      end

      rsp_tr.out_fifo_empty = vif.out_fifo_empty;
      rsp_tr.dout           = vif.dout;

      rsp_ap.write(rsp_tr);
    end
  endtask


  task input_monitor();
    forever begin
      my_sub_sys_req_transaction req_tr;
      my_sub_sys_rsp_transaction rsp_tr;
      int unsigned M;
      int beat_cnt;
      int row_idx;
      int col_idx;
      int row_c;
      int col_c;
      req_tr = my_sub_sys_req_transaction::type_id::create("req_tr", this);
      rsp_tr = my_sub_sys_rsp_transaction::type_id::create("rsp_tr", this);

      @(posedge vif.sys_clk);
      #COMB_DELAY;
      wait (vif.wr_fifo && !vif.in_fifo_full); //begin read
      M = vif.M_minus_one + 1;
      req_tr.ID = req_id++;

      beat_cnt = 0;
      row_idx  = 0;
      col_idx  = 0;

      while(1) begin
        for (int j = 0; j < N; j++) begin
          req_tr.A[col_idx][j] = vif.din[BUS_WIDTH-1-j*DIN_WIDTH -: DIN_WIDTH];
        end
        for (int i = 0; i < N; i++) begin
          req_tr.B[N-1-i][col_idx] = vif.din[DIN_WIDTH*i +: DIN_WIDTH];
        end
        beat_cnt++;
        col_idx++;
        if (beat_cnt == N) begin
          break;
        end
        @(posedge vif.sys_clk);
        #COMB_DELAY;
        wait (vif.wr_fifo && !vif.in_fifo_full);
      end

      req_ap.write(req_tr);
    end
  endtask

endclass

`endif