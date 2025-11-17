`include "systolic_array_if.vh"
`include "sys_arr_pkg.vh"

module systolic_array #(
  parameter int DIN_WIDTH = 8,
  parameter int N         = 4
)(
  systolic_array_if.DUT systolic_array_if   // 使用 interface 的 dut modport
);

always @(*) begin
  systolic_array_if.c_dout = 0;
  systolic_array_if.out_valid = 0;
end

always @(posedge systolic_array_if.clk or sub_sys_if.rst_n) begin
  
end

endmodule
