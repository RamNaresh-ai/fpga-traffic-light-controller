module top #(parameter DIV = 50_000_000)(
    input  wire       clk,
    input  wire       rst,
    output wire [2:0] ns_light,
    output wire [2:0] ew_light
);
    wire ns_tick, ew_tick;
    clock_divider #(.DIV(DIV)) div_ns (.clk(clk), .rst(rst), .tick(ns_tick));
    clock_divider #(.DIV(DIV)) div_ew (.clk(clk), .rst(rst), .tick(ew_tick));
    traffic_fsm fsm (.clk(clk), .rst(rst), .ns_tick(ns_tick), .ew_tick(ew_tick),
                     .ns_light(ns_light), .ew_light(ew_light));
endmodule
