`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.06.2026 12:23:59
// Design Name: 
// Module Name: uart_receiver_tb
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


module uart_receiver_tb;

reg clk;
reg rx;

wire [7:0] data;
wire done;

uart_receiver uut(
.clk(clk),
.rx(rx), 
.data(data),
    .done(done)
);

always #5 clk = ~clk;

initial
begin
    clk = 0;
    rx = 1;      // UART line idle

    #10;

    // Start bit
    rx = 0;
    #10;

    // Send 8'b10100101
    rx = 1; #10;
    rx = 0; #10;
    rx = 1; #10;
    rx = 0; #10;
    rx = 0; #10;
    rx = 1; #10;
    rx = 0; #10;
    rx = 1; #10;

    // Stop bit
    rx = 1;
    #10;

    $finish;
end
initial
begin
    $monitor("Time=%0t rx=%b data=%b done=%b",
              $time, rx, data, done);
end
endmodule
