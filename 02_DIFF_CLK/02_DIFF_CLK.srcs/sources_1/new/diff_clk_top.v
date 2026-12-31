`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/22/2026 08:20:53 PM
// Design Name: 
// Module Name: diff_clk_top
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

module diff_clk_top(
    input clk_p,
    input clk_n,
    input resetn,
    output led
);

    wire clk;

    diff_clk_buffer clock_inst (
        .clk_p(clk_p),
        .clk_n(clk_n),
        .clk(clk)
    );

    // Synchronize the external reset input
    (* ASYNC_REG = "TRUE" *)
    reg [1:0] reset_sync = 2'b00;

    always @(posedge clk) begin
        reset_sync <= {reset_sync[0], resetn};
    end

    led_counter counter_inst (
        .clk(clk),
        .resetn(reset_sync[1]),
        .led(led)
    );

endmodule
