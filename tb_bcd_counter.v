`timescale 1ns/1ps

module tb_bcd_counter;

    // -----------------------------------------
    // Testbench Signals
    // -----------------------------------------
    reg CLK100MHZ;
    reg [15:0] SW;
    wire [7:0] AN;
    wire [7:0] CA;

    // -----------------------------------------
    // Instantiate DUT (Device Under Test)
    // -----------------------------------------
    bcd_counter uut (
        .CLK100MHZ(CLK100MHZ),
        .SW(SW),
        .AN(AN),
        .CA(CA)
    );

    // -----------------------------------------
    // Generate 100 MHz Clock ? 10ns period
    // -----------------------------------------
    initial begin
        CLK100MHZ = 0;
        forever #5 CLK100MHZ = ~CLK100MHZ;  // 5ns HIGH, 5ns LOW
    end

    // -----------------------------------------
    // Test Procedure
    // -----------------------------------------
    initial begin
        $display("Starting BCD counter simulation...");
        
        // Initialize switches
        SW = 16'b0;
        #100;

        // ---------------------------------------------------
        // TEST 1: LOAD MODE (Load 123)
        // ---------------------------------------------------
        $display("Loading digits 1 2 3 ...");

        SW[12] = 1;      // mode_load
        SW[11:8] = 4'd1; // hundreds
        SW[7:4]  = 4'd2; // tens
        SW[3:0]  = 4'd3; // ones
        #100;

        // Disable load mode
        SW[12] = 0;
        #100000; // wait a bit

        // ---------------------------------------------------
        // TEST 2: COUNT UP
        // ---------------------------------------------------
        $display("Counting UP...");
        SW[15] = 1;   // mode_up
        
        #(1_000_000_000); // wait 1 second in sim-time units

        // Turn off mode_up
        SW[15] = 0;

        // ---------------------------------------------------
        // TEST 3: COUNT DOWN
        // ---------------------------------------------------
        $display("Counting DOWN...");
        SW[14] = 1;   // mode_down

        #(1_000_000_000); // wait 1 second

        SW[14] = 0;

        // ---------------------------------------------------
        // TEST 4: DIVIDE BY 4 (increment 4 times per second)
        // ---------------------------------------------------
        $display("Testing divide-by-4 mode...");
        SW[13] = 1;  // mode_div4

        #(1_000_000_000); // wait 1 sec

        SW[13] = 0;

        // ---------------------------------------------------
        // End simulation
        // ---------------------------------------------------
        $display("Simulation complete.");
        $stop;
    end

endmodule