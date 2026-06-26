`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.04.2026 23:49:11
// Design Name: 
// Module Name: moving_avg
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


`timescale 1ns / 1ps

module moving_avg(
    input clk,
    input rst,
    input [31:0] dt,
    output reg [31:0] avg_dt
);

reg [31:0] prev_avg;
(* use_dsp = "yes" *) reg [31:0] mult_result;
reg [31:0] sum;

always @(posedge clk) begin
    if (rst) begin
        prev_avg <= 0;
        avg_dt <= 0;
        mult_result <= 0;
        sum <= 0;
    end else begin
        mult_result <= dt * 3;
        sum <= mult_result + prev_avg;
        avg_dt <= sum >> 2;
        prev_avg <= avg_dt;
    end
end

endmodule
