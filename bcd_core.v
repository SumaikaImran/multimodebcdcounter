module bcd_core(
    input  wire clk,
    input  wire tick,
    input  wire [15:0] SW,
    output reg [3:0] d0,
    output reg [3:0] d1,
    output reg [3:0] d2,
    output reg [3:0] d3
);

    wire mode_up   = SW[15];
    wire mode_down = SW[14];
    wire mode_div4 = SW[13];
    wire mode_load = SW[12];

    wire [3:0] load3 = 4'b0000;
    wire [3:0] load2 = SW[11:8];
    wire [3:0] load1 = SW[7:4];
    wire [3:0] load0 = SW[3:0];

    integer t0, t1, t2, t3, i;

    always @(posedge clk) begin
        // LOAD MODE
        if (mode_load) begin
            d3 <= (load3 > 9) ? 4'b1111 : load3;
            d2 <= (load2 > 9) ? 4'b1111 : load2;
            d1 <= (load1 > 9) ? 4'b1111 : load1;
            d0 <= (load0 > 9) ? 4'b1111 : load0;
        end
        // COUNTING MODES
        else if (tick) begin
            t0 = d0; t1 = d1; t2 = d2; t3 = d3;

            if (mode_div4) begin
                for (i=0;i<4;i=i+1) begin
                    {t3,t2,t1,t0} = increment_bcd(t3,t2,t1,t0);
                end
            end else if (mode_up) begin
                {t3,t2,t1,t0} = increment_bcd(t3,t2,t1,t0);
            end else if (mode_down) begin
                {t3,t2,t1,t0} = decrement_bcd(t3,t2,t1,t0);
            end

            d0 <= t0; d1 <= t1; d2 <= t2; d3 <= t3;
        end
    end

    // Increment BCD by 1
    function [15:0] increment_bcd;
        input [3:0] x3, x2, x1, x0;
        reg [15:0] val;
        begin
            val = x3*1000 + x2*100 + x1*10 + x0 + 1;
            if (val > 9999) val = 0;
            increment_bcd = {val/1000, (val%1000)/100, (val%100)/10, val%10};
        end
    endfunction

    // Decrement BCD by 1
    function [15:0] decrement_bcd;
        input [3:0] x3, x2, x1, x0;
        reg [15:0] val;
        begin
            val = x3*1000 + x2*100 + x1*10 + x0;
            val = (val == 0) ? 9999 : val-1;
            decrement_bcd = {val/1000, (val%1000)/100, (val%100)/10, val%10};
        end
    endfunction

endmodule
