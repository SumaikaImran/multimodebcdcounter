module clk_divider_1hz(
    input  wire clk_in,
    output reg  clk_out
);
    localparam DIV_COUNT = 100_000_000;
    reg [26:0] cnt = 0;

    always @(posedge clk_in) begin
        if (cnt == DIV_COUNT - 1) begin
            cnt <= 0;
            clk_out <= 1;
        end else begin
            cnt <= cnt + 1;
            clk_out <= 0;
        end
    end
endmodule
