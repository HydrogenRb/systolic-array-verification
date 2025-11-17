`ifndef SYS_ARR_PKG_VH
`define SYS_ARR_PKG_VH

package sys_arr_pkg;
  timeunit 1ns;
  timeprecision 1ps;

  parameter time TIME_PERIOD_SYS = 20ns; //ns
  parameter time TIME_PERIOD_SR = 20ns;
  parameter DIN_WIDTH = 8; //bits
  parameter N = 4; //bytes
  parameter time COMB_DELAY = 1ns; //ns
endpackage

`endif
