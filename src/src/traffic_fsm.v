// Divides the system clock down to a 1-cycle "tick" pulse (1 Hz at 50 MHz by default)
module clock_divider #(parameter DIV = 50_000_000)(
    input  wire clk,
    input  wire rst,
    output reg  tick
);
    reg [31:0] cnt;
    always @(posedge clk) begin
        if (rst) begin
            cnt  <= 0;
            tick <= 0;
        end else if (cnt == DIV - 1) begin
            cnt  <= 0;
            tick <= 1;
        end else begin
            cnt  <= cnt + 1;
            tick <= 0;
        end
    end
endmodule
