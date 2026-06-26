`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.04.2026 23:46:54
// Design Name: 
// Module Name: pulse_gen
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


module pulse_gen(
    input clk,
    input rst,
    output reg pulse
);

reg [31:0] counter;
reg [31:0] period;
reg [31:0] global_counter;  // NEW

always @(posedge clk) begin
    if (rst) begin
        counter <= 0;
        global_counter <= 0;
        pulse <= 0;
        period <= 20;
    end else begin

        // Global time counter
        global_counter <= global_counter + 1;

        // ? Inject fault after some time
        if (global_counter > 200)
            period <= 40;

        // Pulse generation
        if (counter == period) begin
            pulse <= 1;
            counter <= 0;
        end else begin
            pulse <= 0;
            counter <= counter + 1;
        end
    end
end

endmodule