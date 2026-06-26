`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.04.2026 23:58:53
// Design Name: 
// Module Name: tb_top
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


`timescale 1ns/1ps

module tb_top;

reg clk;
reg rst;

// Instantiate DUT
top uut (
    .clk(clk),
    .rst(rst)
);

// Clock generation (100 MHz)
always #5 clk = ~clk;

initial begin
    clk = 0;
    rst = 1;

    // Reset
    #20;
    rst = 0;

    // Run normal condition
    #200000;

    // ---- Inject anomaly ----
    // Force abnormal delay by pausing clock effect (or modify PERIOD in pulse_gen)

    #200000;

    // Finish
    $finish;
end

// Monitor signals
initial begin
    $monitor("Time=%0t | dt=%d | avg_dt=%d | fault=%b",
              $time,
              uut.dt,
              uut.avg_dt,
              uut.fault);
end

initial begin
    $monitor("time=%0t pulse=%b dt=%d avg_dt=%d fault=%b",
              $time, uut.pulse, uut.dt, uut.avg_dt, uut.fault);
end

endmodule