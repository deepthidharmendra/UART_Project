`timescale 1ns/1ps

module uart_loopback_tb;


// Testbench Signals

reg clk;
reg rst;
reg tx_start;
reg baud_tick;
reg [7:0] tx_data;

wire uart_line;

wire tx_busy;

wire [7:0] rx_data;
wire rx_done;
wire rx_busy;


// UART Transmitter
uart_tx transmitter
(
    .clk(clk),
    .rst(rst),
    .tx_start(tx_start),
    .baud_tick(baud_tick),
    .tx_data(tx_data),

    .tx(uart_line),
    .tx_busy(tx_busy)
);


// UART Receiver

uart_rx receiver
(
    .clk(clk),
    .rst(rst),
    .baud_tick(baud_tick),

    .rx(uart_line),

    .rx_data(rx_data),
    .rx_done(rx_done),
    .rx_busy(rx_busy)
);

// 100 MHz Clock

always #5 clk = ~clk;

// Baud Tick Generator
always
begin
    baud_tick = 0;
    #85;
    baud_tick = 1;
    #10;
end

// Test Sequence

initial
begin

    $dumpfile("uart_loopback.vcd");
    $dumpvars(0, uart_loopback_tb);

    clk = 0;
    rst = 1;
    tx_start = 0;
    tx_data = 8'b10110010;

    #20;
    rst = 0;

    #30;

    // Start Transmission

    tx_start = 1;
    #10;
    tx_start = 0;

   
    // Wait for Transmission + Reception

    #1500;

    $finish;

end

endmodule