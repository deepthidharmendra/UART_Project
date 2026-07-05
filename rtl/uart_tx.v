module uart_tx #(parameter DATA_BITS = 8)
(
    input wire clk,
    input wire rst,
    input wire tx_start,
    input wire baud_tick,
    input wire [DATA_BITS-1:0] tx_data,

    output reg tx,
    output reg tx_busy
);

    // FSM States
    localparam IDLE  = 2'b00;
    localparam START = 2'b01;
    localparam DATA  = 2'b10;
    localparam STOP  = 2'b11;

    reg [1:0] state;

    reg [DATA_BITS-1:0] shift_register;
    reg [2:0] bit_counter;

    always @(posedge clk)
    begin

        if(rst)
        begin
            state <= IDLE;
            tx <= 1'b1;
            tx_busy <= 1'b0;
            shift_register <= 0;
            bit_counter <= 0;
        end

        else
        begin

            case(state)

            //-----------------------------------------
            // IDLE
            //-----------------------------------------
            IDLE:
            begin
                tx <= 1'b1;
                tx_busy <= 1'b0;

                if(tx_start)
                begin
                    shift_register <= tx_data;
                    bit_counter <= 0;
                    tx_busy <= 1'b1;
                    state <= START;
                end
            end

            //-----------------------------------------
            // START
            //-----------------------------------------
            START:
            begin
                tx <= 1'b0;
                tx_busy <= 1'b1;

                if(baud_tick)
                    state <= DATA;
            end

            //-----------------------------------------
            // DATA
            //-----------------------------------------
            DATA:
            begin
                tx_busy <= 1'b1;

                if(baud_tick)
                begin
                    tx <= shift_register[0];
                    shift_register <= shift_register >> 1;
                    bit_counter <= bit_counter + 1;

                    if(bit_counter == 3'd7)
                        state <= STOP;
                end
            end

            //-----------------------------------------
            // STOP
            //-----------------------------------------
            STOP:
            begin
                tx <= 1'b1;
                tx_busy <= 1'b1;

                if(baud_tick)
                begin
                    state <= IDLE;
                    tx_busy <= 1'b0;
                end
            end

            endcase

        end

    end

endmodule