`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.06.2026 12:16:10
// Design Name: 
// Module Name: uart_receiver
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


module uart_receiver(
     input clk,
     input rx,
     output reg [7:0] data,
     output reg done

    );
    
    reg [3:0] bit_count;
    initial begin
    data = 8'b00000000;
    bit_count = 0;
    done = 0;
    end
    always @(posedge clk)
    begin 
    done <=0;
    if (rx == 0 && bit_count == 0)
    bit_count <=1;
    else if(bit_count >=1 && bit_count <=8 )
    begin 
    data[bit_count-1] <= rx;
    bit_count <=bit_count +1;
    end
    else if(bit_count == 9)
        begin
            done <= 1;
            bit_count <= 0;
            end
       end     
endmodule
