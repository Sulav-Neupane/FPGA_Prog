`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/22/2026 08:14:56 PM
// Design Name: 
// Module Name: diff_clk_buffer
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


module diff_clk_buffer(
    input clk_p,
    input clk_n,
    output clk
    );
    wire clk_single;

    IBUFDS diff_buffer (
        .I(clk_p),
        .IB(clk_n),
        .O(clk_single)
    );

    BUFG global_buffer (
        .I(clk_single),
        .O(clk)
    );
endmodule
