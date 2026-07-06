
// Project Name : UART Transmitter and Receiver
// Module Name  : Baud Rate Generator
// File Name    : baud_generator.v
//
// Author       : Deepthi Dharmendra

module baud_generator
#(
    parameter BAUD_DIV = 5208
)
(
    input  wire clk,       // System clock
    input  wire reset,     // Active HIGH reset

    output reg  tick       // One-clock-cycle baud pulse
);

    
    reg [15:0] counter;

   

    // Executes on every positive edge of the system clock.
    
    always @(posedge clk)
    begin

       //reset
        if (reset)
        begin
            counter <= 16'd0;
            tick    <= 1'b0;
        end
        
        // NORMAL OPERATION
        else
        begin

          
            // If counter reaches BAUD_DIV,
            // generate ONE baud tick.
            if(counter == BAUD_DIV-1)
            begin

                // Restart counting
                counter <= 16'd0;

                // Generate one-clock-cycle pulse
                tick <= 1'b1;

            end

            //continue counting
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