`include "sub_sys_if.vh"
`include "sys_arr_pkg.vh"

module sub_sys #(
  parameter int DIN_WIDTH = 8,
  parameter int N = 4,
  parameter int BUS_WIDTH = 2*DIN_WIDTH*N
)(
  sub_sys_if.DUT sub_sys_if
);
logic calculation_flag;
int unsigned wr_count;
int unsigned n_wr_count;
int unsigned M_reg;
int unsigned latency_count;
int unsigned n_latency_count;
int unsigned row_idx;
logic n_out_fifo_empty;

  typedef enum logic [1:0] {
    S_IDLE,
    S_WAIT,
    S_OUTPUT
  } state_t;
  state_t state, state_next;

always @(posedge sub_sys_if.sys_clk or sub_sys_if.rst_n) begin
  if(!sub_sys_if.rst_n)begin
    wr_count <= 0;
    latency_count <= 0;

    sub_sys_if.in_fifo_full <= 0;
    sub_sys_if.dout <= 0;
    sub_sys_if.out_fifo_empty <= 1;
  end else begin
    wr_count <= n_wr_count;
    latency_count <= n_latency_count;

    sub_sys_if.in_fifo_full <= 0;
    sub_sys_if.dout <= n_latency_count;
    sub_sys_if.out_fifo_empty <= n_out_fifo_empty;
  end
end

always @(*) begin
  if(sub_sys_if.wr_fifo == 1 && ~sub_sys_if.in_fifo_full) n_wr_count = wr_count + 1;
  else n_wr_count = wr_count;

  if(wr_count >= N) calculation_flag = 1;
  else calculation_flag = 0;

  if(calculation_flag == 1)n_latency_count = latency_count+1;
  else n_latency_count = latency_count;

  if(latency_count >= N+sub_sys_if.M_minus_one) n_out_fifo_empty = 0;
  else n_out_fifo_empty = 1;
end

always @(*)begin
end


endmodule