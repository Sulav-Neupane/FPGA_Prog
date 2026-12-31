`timescale 1ns / 1ps

module led_counter(
    input clk,
    input resetn,
    output reg led
);

    reg [25:0] count;

    always @(posedge clk) begin
        if (!resetn) begin
            count <= 26'd0;
            led <= 1'b0;
        end
        else if (count == 26'd49_999_999) begin
            count <= 26'd0;
            led <= ~led;
        end
        else begin
            count <= count + 1'b1;
        end
    end

endmodule