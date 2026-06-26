`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.04.2026 23:54:52
// Design Name: 
// Module Name: circular_buffer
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


module circular_buffer(
    input clk,
    input rst,
    input [31:0] data_in,
    input capture_enable   // from FSM
);

// Internal memory
reg [31:0] buffer [0:255];
reg [7:0] wr_ptr;

always @(posedge clk) begin
    if (rst) begin
        wr_ptr <= 0;
    end else begin
        if (!capture_enable) begin
            buffer[wr_ptr] <= data_in;
            wr_ptr <= wr_ptr + 1;
        end
        // else: stop writing (freeze buffer)
    end
end

endmodule