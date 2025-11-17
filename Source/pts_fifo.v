// $Id: $
// File name:   flex_pts_sr.sv
// Created:     2/7/2024
// Author:      Rongbo Hu
// Lab Section: 337-018
// Version:     2.0  Change for tetramem

module flex_pts_sr
#(parameter NUM_BITS = 4,
parameter SHIFT_MSB = 1)
(
  input logic clk,
  input logic n_rst,
  input logic shift_enable,
  input logic load_enable,
  input logic [NUM_BITS-1:0] parallel_in, //Size of this variable?
  output logic serial_out
);

  logic [NUM_BITS-1:0] next_parallel;
  logic [NUM_BITS-1:0] temp_parallel;
  logic temp;

  always@(posedge clk or negedge n_rst)
  begin
	  if (1'b0 == n_rst) begin
      temp_parallel = {NUM_BITS{1'b1}};
    end
	  else begin
      temp_parallel = next_parallel;
	  end
  end

  always@(*) begin
    if(SHIFT_MSB) begin
        serial_out = temp_parallel[NUM_BITS-1];
    end
    else begin
        serial_out = temp_parallel[0];
    end
  end
  
  always@(*) begin
  next_parallel = temp_parallel;
    if(load_enable && SHIFT_MSB) begin
        next_parallel = parallel_in;
    end
    else if(shift_enable && SHIFT_MSB)begin
      next_parallel = {temp_parallel[NUM_BITS-2:0], 1'b1};
    end
    else if(load_enable && (!SHIFT_MSB)) begin
        next_parallel = parallel_in;
    end
    else if(shift_enable & (!SHIFT_MSB)) begin
      next_parallel = {1'b1, temp_parallel[NUM_BITS-1:1]};
    end 
    else begin
    end
  end

endmodule
