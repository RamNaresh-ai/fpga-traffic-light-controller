`timescale 1ns/1ps
module traffic_tb;
    reg clk = 0, rst = 1;
    wire [2:0] ns_light, ew_light;
    integer errors = 0;

    top #(.DIV(4)) dut (.clk(clk), .rst(rst), .ns_light(ns_light), .ew_light(ew_light));

    always #5 clk = ~clk;

    // Safety check: both directions must never be green together
    always @(posedge clk)
        if (ns_light[0] && ew_light[0]) begin
            errors = errors + 1;
            $display("ERROR: both directions green at %0t", $time);
        end

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, traffic_tb);
        #40 rst = 0;
        #6000;
        if (errors == 0) $display("PASS: no conflicting greens");
        else             $display("FAIL: %0d conflicts", errors);
        $finish;
    end
endmodule
