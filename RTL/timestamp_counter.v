`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.04.2026 23:47:31
// Design Name: 
// Module Name: timestamp_counter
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


module timestamp_counter(
    input clk,
    input rst,
    output reg [31:0] time_count
);

always @(posedge clk) begin
    if (rst)
        time_count <= 0;
    else
        time_count <= time_count + 1;
end

endmodule
