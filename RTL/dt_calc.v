`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.04.2026 23:48:17
// Design Name: 
// Module Name: dt_calc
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


module dt_calc(
    input clk,
    input rst,
    input pulse,
    input [31:0] time_count,
    output reg [31:0] dt
);

reg [31:0] prev_time;
reg pulse_d;

always @(posedge clk) begin
    if (rst) begin
        prev_time <= 0;
        dt <= 0;
        pulse_d <= 0;
    end else begin
        pulse_d <= pulse;

        // Detect rising edge of pulse
        if (pulse && !pulse_d) begin
            dt <= time_count - prev_time;
            prev_time <= time_count;
        end
    end
end

endmodule
