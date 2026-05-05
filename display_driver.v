module display_driver(
    input  wire clk,
    input  wire [3:0] d0, d1, d2, d3,
    output reg [7:0] AN,
    output reg [7:0] CA
);
    reg [15:0] refresh = 0;
    reg [1:0] digit_sel = 0;
    reg [3:0] nibble;

    always @(posedge clk) begin
        refresh <= refresh + 1;
        if (refresh == 0)
            digit_sel <= digit_sel + 1;
    end

    always @(*) begin
        case(digit_sel)
            2'd0: begin AN=8'b11111110; nibble=d0; end
            2'd1: begin AN=8'b11111101; nibble=d1; end
            2'd2: begin AN=8'b11111011; nibble=d2; end
            2'd3: begin AN=8'b11110111; nibble=d3; end
        endcase
    end

    always @(*) begin
        case(nibble)
            4'd0: CA=8'b11000000;
            4'd1: CA=8'b11111001;
            4'd2: CA=8'b10100100;
            4'd3: CA=8'b10110000;
            4'd4: CA=8'b10011001;
            4'd5: CA=8'b10010010;
            4'd6: CA=8'b10000010;
            4'd7: CA=8'b11011000;
            4'd8: CA=8'b10000000;
            4'd9: CA=8'b10011000;
            default: CA=8'b11111111;
        endcase
    end
endmodule
