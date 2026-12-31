module led_counter_200(
    input clk,
    input resetn,
    output reg led
);

    reg [26:0] count;

    always @(posedge clk) begin
        if (!resetn) begin
            count <= 27'd0;
            led <= 1'b0;
        end
        else if (count == 27'd99_999_999) begin
            count <= 27'd0;
            led <= ~led;
        end
        else begin
            count <= count + 1'b1;
        end
    end

endmodule