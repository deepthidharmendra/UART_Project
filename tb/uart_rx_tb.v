`timescale 1ns/1ps

module uart_rx_tb;

reg clk;
reg rst;
reg baud_tick;
reg rx;

wire [7:0] rx_data;
wire rx_done;
wire rx_busy;

uart_rx uut
(
    .clk(clk),
    .rst(rst),
    .baud_tick(baud_tick),
    .rx(rx),
    .rx_data(rx_data),
    .rx_done(rx_done),
    .rx_busy(rx_busy)
);


// Clock

always #5 clk = ~clk;

// Baud Tick

always
begin
    baud_tick = 0;
    #90;
    baud_tick = 1;
    #10;
end


// Test

initial
begin

    $dumpfile("uart_rx.vcd");
    $dumpvars(0, uart_rx_tb);

    clk = 0;
    rst = 1;
    rx = 1;

    #20;
    rst = 0;

   
    // Start Bit
    
    #60;
    rx = 0;

   
    // Data = 8'b10110010
    // LSB First
    

    #100 rx = 0;
    #100 rx = 1;
    #100 rx = 0;
    #100 rx = 0;
    #100 rx = 1;
    #100 rx = 1;
    #100 rx = 0;
    #100 rx = 1;

   
    // Stop Bit
    
    #100 rx = 1;

    #300;

    $finish;

end

endmodule