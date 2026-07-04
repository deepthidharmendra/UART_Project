//==============================================================================
// Project Name : UART Transmitter and Receiver
// Module Name  : Baud Generator Testbench
// File Name    : baud_generator_tb.v
//
// Author       : Deepthi Dharmendra
//
//------------------------------------------------------------------------------
// DESCRIPTION
//------------------------------------------------------------------------------
// This testbench verifies the baud_generator module.
//
// It performs the following:
// 1. Generates a clock
// 2. Applies reset
// 3. Runs the simulation
// 4. Dumps waveform for GTKWave
//
// NOTE:
// This is NOT synthesizable.
// Testbenches are only used for simulation.
//==============================================================================

`timescale 1ns/1ps

module baud_generator_tb;

    //----------------------------------------------------------------------
    // Testbench Signals
    //----------------------------------------------------------------------

    reg clk;
    reg reset;

    wire tick;

    //----------------------------------------------------------------------
    // Instantiate the DUT (Device Under Test)
    //----------------------------------------------------------------------

    // IMPORTANT:
    // For simulation, we use BAUD_DIV = 10
    // instead of 5208 so we don't have to wait long.
    baud_generator #(
        .BAUD_DIV(10)
    ) DUT (
        .clk(clk),
        .reset(reset),
        .tick(tick)
    );

    //----------------------------------------------------------------------
    // Clock Generation
    //
    // Clock Period = 10 ns
    //----------------------------------------------------------------------

    initial begin

        clk = 0;

        forever #5 clk = ~clk;

    end

    //----------------------------------------------------------------------
    // Apply Reset
    //----------------------------------------------------------------------

    initial begin

        reset = 1;

        // Keep reset active for 20 ns
        #20;

        reset = 0;

    end

    //----------------------------------------------------------------------
    // Generate Waveform
    //----------------------------------------------------------------------

    initial begin

        $dumpfile("baud_generator.vcd");

        $dumpvars(0, baud_generator_tb);

    end

    //----------------------------------------------------------------------
    // End Simulation
    //----------------------------------------------------------------------

    initial begin

        // Run simulation for 300 ns
        #300;

        $finish;

    end

endmodule