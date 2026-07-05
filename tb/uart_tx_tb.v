`timescale 1ns/1ps

module uart_tx_tb;

reg clk;
reg rst;
reg tx_start;
reg baud_tick;
reg [7:0] tx_data;

wire tx;
wire tx_busy;

uart_tx uut
(
    .clk(clk),
    .rst(rst),
    .tx_start(tx_start),
    .baud_tick(baud_tick),
    .tx_data(tx_data),
    .tx(tx),
    .tx_busy(tx_busy)
);

//------------------------------------------------
// 100 MHz Clock
//------------------------------------------------
always #5 clk = ~clk;

//------------------------------------------------
// Generate baud tick every 100 ns
//------------------------------------------------
always
begin
    baud_tick = 0;
    #90;
    baud_tick = 1;
    #10;
end

//------------------------------------------------
// Test
//------------------------------------------------
initial
begin

    $dumpfile("uart_tx.vcd");
    $dumpvars(0, uart_tx_tb);

    clk = 0;
    rst = 1;
    tx_start = 0;
    tx_data = 8'b10110010;

    #20;
    rst = 0;

    #30;

    tx_start = 1;
    #10;
    tx_start = 0;

    #1200;

    $finish;

end

endmodule