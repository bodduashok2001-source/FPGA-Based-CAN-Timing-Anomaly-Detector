`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.04.2026 23:57:44
// Design Name: 
// Module Name: top
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////



module top(
    input clk,
    input rst,

    // Outputs for hardware visibility
    output [31:0] dt_out,
    output [31:0] avg_dt_out,
    output fault_out,
    output capture_enable_out
);

// Internal wires
wire pulse;
wire [31:0] time_count;
wire [31:0] dt;
wire [31:0] avg_dt;
wire fault;
wire capture_enable;

// Thresholds (can later connect to VIO)
reg [31:0] th_high = 25;
reg [31:0] th_low  = 10;

// Instantiate modules
pulse_gen u1 (.clk(clk), .rst(rst), .pulse(pulse));

timestamp_counter u2 (.clk(clk), .rst(rst), .time_count(time_count));

dt_calc u3 (.clk(clk), .rst(rst), .pulse(pulse), .time_count(time_count), .dt(dt));

moving_avg u4 (.clk(clk), .rst(rst), .dt(dt), .avg_dt(avg_dt));

comparator u5 (.avg_dt(avg_dt), .th_high(th_high), .th_low(th_low), .fault(fault));

fsm_controller u6 (.clk(clk), .rst(rst), .fault(fault), .capture_enable(capture_enable));

circular_buffer u7 (.clk(clk), .rst(rst), .data_in(dt), .capture_enable(capture_enable));

// Assign outputs
assign dt_out = dt;
assign avg_dt_out = avg_dt;
assign fault_out = fault;
assign capture_enable_out = capture_enable;

endmodule