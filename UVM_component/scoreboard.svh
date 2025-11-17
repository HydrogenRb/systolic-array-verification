`ifndef MY_SUB_SYS_SCOREBOARD_SVH
`define MY_SUB_SYS_SCOREBOARD_SVH

`include "uvm_macros.svh"
import uvm_pkg::*;
import sys_arr_pkg::*;
`include "req_transaction.svh"
`include "rsp_transaction.svh"

`uvm_analysis_imp_decl(_req)
`uvm_analysis_imp_decl(_rsp)

class my_sub_sys_scoreboard extends uvm_component;
  `uvm_component_utils(my_sub_sys_scoreboard)

  uvm_analysis_imp_req#(my_sub_sys_req_transaction, my_sub_sys_scoreboard) req_imp;
  uvm_analysis_imp_rsp#(my_sub_sys_rsp_transaction, my_sub_sys_scoreboard) rsp_imp;

  my_sub_sys_req_transaction m_req_q[$];

  function new(string name = "my_sub_sys_scoreboard", uvm_component parent = null);
    super.new(name, parent);
    req_imp = new("req_imp", this);
    rsp_imp = new("rsp_imp", this);
  endfunction

  function automatic void diaplay(
    input bit [DIN_WIDTH-1:0] A [N][N],
    input bit [DIN_WIDTH-1:0] B [N][N],
    input bit [2*DIN_WIDTH-1:0] C [N][N]);
    int i, j, k;
    string line;
    `uvm_info("MATRIX_DISPLAY", "The matrix is", UVM_LOW)
    `uvm_info("MAT_A", "Matrix A:", UVM_LOW)
    for (i = 0; i < N; i++) begin
      line = "";
      for (j = 0; j < N; j++) begin
        line = {line, $sformatf("%0h ", $signed(A[i][j]))};
      end
      `uvm_info("MAT_A", line, UVM_LOW)
    end
    `uvm_info("MAT_B", "Matrix B:", UVM_LOW)
    for (i = 0; i < N; i++) begin
      line = "";
      for (j = 0; j < N; j++) begin
        line = {line, $sformatf("%0h ", $signed(B[i][j]))};
      end
      `uvm_info("MAT_B", line, UVM_LOW)
    end
    `uvm_info("MAT_C", "Matrix C = A * B:", UVM_LOW)
    for (i = 0; i < N; i++) begin
      line = "";
      for (j = 0; j < N; j++) begin
        line = {line, $sformatf("%0h ", $signed(C[i][j]))};
      end
      `uvm_info("MAT_C", line, UVM_LOW)
    end
  endfunction

  function automatic void calc_c(
    input  bit [DIN_WIDTH-1:0] A [N][N],
    input  bit [DIN_WIDTH-1:0] B [N][N],
    output bit [2*DIN_WIDTH-1:0] C [N][N]);
      int i, j, k;
      int signed acc;
      for (i = 0; i < N; i++) begin
        for (j = 0; j < N; j++) begin
          acc = 0;
          for (k = 0; k < N; k++) begin
            acc += $signed(A[i][k]) * $signed(B[k][j]);
          end
          C[i][j] = acc;
        end
      end
      diaplay (A, B, C);
  endfunction

  function void write_req(my_sub_sys_req_transaction tr);
    m_req_q.push_back(tr);
    `uvm_info("SCOREBOARD_REQ",$sformatf("Got req ID=%0d, queue size=%0d", tr.ID, m_req_q.size()), UVM_MEDIUM)
  endfunction

  function void write_rsp(my_sub_sys_rsp_transaction rsp);
    my_sub_sys_req_transaction   req;
    bit [2*DIN_WIDTH-1:0] exp_C [N][N];
    int i, j;
    string line;
    if (m_req_q.size() == 0) begin
      `uvm_error("SCOREBOARD_RSP", "Got rsp but req queue is empty (DUT produced extra result?)")
      return;
    end
    req = m_req_q.pop_front();
    `uvm_info("SCOREBOARD_REQ",$sformatf("Checking req against req ID=%0d", req.ID),UVM_MEDIUM)
    `uvm_info("SCOREBOARD_RSP",$sformatf("Checking rsp against req ID=%0d", rsp.ID),UVM_MEDIUM)
    calc_c(req.A, req.B, exp_C);
    `uvm_info("MAT_REAL_C", "Matrix C = A * B from systoli array:", UVM_LOW)
    for (i = 0; i < N; i++) begin
      line = "";
      for (j = 0; j < N; j++) begin
        line = {line, $sformatf("%0h ", $signed(rsp.C[i][j]))};
      end
      `uvm_info("MAT_C", line, UVM_LOW)
    end
    for (i = 0; i < N; i++) begin
      for (j = 0; j < N; j++) begin
        if (rsp.C[i][j] !== exp_C[i][j]) begin
          `uvm_error("SCOREBOARD_MISMATCH",$sformatf("C mismatch at (i=%0d, j=%0d)",i, j))
        end
        else begin
          `uvm_info("SCOREBOARD_MATCH",$sformatf("C match at (i=%0d, j=%0d)",i, j),UVM_LOW)
        end
      end
    end
  endfunction

endclass

`endif
