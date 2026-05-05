module bcd_counter(
    input  wire CLK100MHZ,
    input  wire [15:0] SW,
    output wire [7:0] AN,
    output wire [7:0] CA
);

    wire tick_1hz;
    wire [3:0] d0, d1, d2, d3;

    // -----------------------------------------
    // 1 Hz Clock divider
    // -----------------------------------------
    clk_divider_1hz clkdiv (
        .clk_in(CLK100MHZ),
        .clk_out(tick_1hz)
    );

    // -----------------------------------------
    // BCD Counter
    // -----------------------------------------
    bcd_core counter (
        .clk(CLK100MHZ),
        .tick(tick_1hz),
        .SW(SW),
        .d0(d0),
        .d1(d1),
        .d2(d2),
        .d3(d3)
    );

    // -----------------------------------------
    // 7-segment display driver
    // -----------------------------------------
    display_driver disp (
        .clk(CLK100MHZ),
        .d0(d0), .d1(d1), .d2(d2), .d3(d3),
        .AN(AN),
        .CA(CA)
    );

endmodule
