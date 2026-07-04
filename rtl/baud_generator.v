//==============================================================================
// Project Name : UART Transmitter and Receiver
// Module Name  : Baud Rate Generator
// File Name    : baud_generator.v
//
// Author       : Deepthi Dharmendra
//
//------------------------------------------------------------------------------
// DESCRIPTION
//------------------------------------------------------------------------------
//
// UART (Universal Asynchronous Receiver Transmitter) does NOT have a clock wire.
// Therefore, both the transmitter and receiver must agree on a common baud rate.
//
// Example:
//     System Clock = 50 MHz
//     UART Baud    = 9600 bits/sec
//
// The FPGA/system clock is much faster than the UART transmission speed.
//
// Therefore, we use this module to divide the fast clock into a slower timing
// pulse called "baud_tick".
//
// IMPORTANT:
//
// This module DOES NOT generate another clock.
//
// Instead, it generates a ONE CLOCK CYCLE PULSE called "tick".
//
// This pulse tells the UART:
//
//      "Transmit (or receive) the next bit now."
//
//------------------------------------------------------------------------------
// BLOCK DIAGRAM
//------------------------------------------------------------------------------
//
//                +--------------------------+
//    clk ------->|                          |
//                |   Baud Rate Generator    |-------> tick
//  reset ------->|                          |
//                +--------------------------+
//
//------------------------------------------------------------------------------
// SYNTHESIZABLE : YES
//==============================================================================

module baud_generator
#(
    //-------------------------------------------------------------------------
    // Parameter
    //
    // BAUD_DIV determines how many clock cycles must pass before generating
    // one baud tick.
    //
    // Example:
    //
    // System Clock = 50,000,000 Hz
    // Baud Rate    = 9600
    //
    // BAUD_DIV = 50,000,000 / 9600
    //          ≈ 5208
    //
    // We will use 5208 for learning.
    //-------------------------------------------------------------------------
    parameter BAUD_DIV = 5208
)
(
    input  wire clk,       // System clock
    input  wire reset,     // Active HIGH reset

    output reg  tick       // One-clock-cycle baud pulse
);

    //----------------------------------------------------------------------
    // Counter Register
    //
    // This counter counts the number of system clock cycles.
    //----------------------------------------------------------------------
    reg [15:0] counter;

    //----------------------------------------------------------------------
    // Sequential Logic
    //
    // Executes on every positive edge of the system clock.
    //----------------------------------------------------------------------
    always @(posedge clk)
    begin

        //------------------------------------------------------------------
        // RESET CONDITION
        //------------------------------------------------------------------
        if (reset)
        begin
            counter <= 16'd0;
            tick    <= 1'b0;
        end

        //------------------------------------------------------------------
        // NORMAL OPERATION
        //------------------------------------------------------------------
        else
        begin

            //--------------------------------------------------------------
            // If counter reaches BAUD_DIV,
            // generate ONE baud tick.
            //--------------------------------------------------------------
            if(counter == BAUD_DIV-1)
            begin

                // Restart counting
                counter <= 16'd0;

                // Generate one-clock-cycle pulse
                tick <= 1'b1;

            end

            //--------------------------------------------------------------
            // Continue counting
            //--------------------------------------------------------------
            else
            begin

                // Increment counter
                counter <= counter + 1'b1;

                // Tick remains LOW
                tick <= 1'b0;

            end

        end

    end

endmodule