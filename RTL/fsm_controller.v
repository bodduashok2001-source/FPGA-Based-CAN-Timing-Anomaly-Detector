`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.04.2026 23:53:19
// Design Name: 
// Module Name: fsm_controller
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


module fsm_controller(
    input clk,
    input rst,
    input fault,
    output reg capture_enable
);

// State encoding (Verilog style)
parameter SYNC_WAIT = 3'b000;
parameter LOCKED    = 3'b001;
parameter ANOMALY   = 3'b010;
parameter CAPTURE   = 3'b011;
parameter RECOVER   = 3'b100;

reg [2:0] state;

always @(posedge clk) begin
    if (rst) begin
        state <= SYNC_WAIT;
        capture_enable <= 0;
    end else begin
        case(state)

            SYNC_WAIT: begin
                state <= LOCKED;
                capture_enable <= 0;
            end

            LOCKED: begin
                capture_enable <= 0;
                if (fault)
                    state <= ANOMALY;
            end

            ANOMALY: begin
                state <= CAPTURE;
            end

            CAPTURE: begin
                capture_enable <= 1;
                state <= RECOVER;
            end

            RECOVER: begin
                capture_enable <= 0;
                state <= LOCKED;
            end

            default: state <= SYNC_WAIT;

        endcase
    end
end

endmodule
