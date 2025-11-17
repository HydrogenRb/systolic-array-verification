`ifndef TB_SYSTOLIC_SV
`define TB_SYSTOLIC_SV
`timescale 1ns/1ps

`include "uvm_macros.svh"
import uvm_pkg::*;
`include "sys_arr_pkg.vh"
import sys_arr_pkg::*;
`include "sub_sys_if.vh"
`include "sub_sys.v"
`include "test.svh"

module tb_systolic;

  logic sys_clk;
  logic sr_clk;
  logic rst_n;

  // change parameters in sys_arr_pkg
  initial begin
    sys_clk = 1'b0;
    forever #(TIME_PERIOD_SYS/2) sys_clk = ~sys_clk;
  end

  initial begin
    sr_clk = 1'b0;
    forever #(TIME_PERIOD_SR/2) sr_clk = ~sr_clk;
  end

  sub_sys_if #(
    .DIN_WIDTH(DIN_WIDTH),
    .N(N)
  ) sub_sys_if (
    .sys_clk(sys_clk),
    .sr_clk(sr_clk),
    .rst_n(rst_n)
  );

  sub_sys #(
    .DIN_WIDTH(DIN_WIDTH),
    .N(N)
  ) dut_sub_sys(
    .sub_sys_if(sub_sys_if)
  );

  task automatic reset;
  begin
    rst_n = 1'b0;
    repeat(2) @(posedge sys_clk);
    rst_n = 1'b1;
    repeat(2) @(posedge sys_clk);
  end
  endtask

  initial begin
    uvm_config_db#(virtual sub_sys_if#(.DIN_WIDTH(DIN_WIDTH),.N(N)))::set(null, "", "sub_sys_vif", sub_sys_if);
    run_test("test");
  end

  initial begin
    reset();
  end

endmodule

`endif
