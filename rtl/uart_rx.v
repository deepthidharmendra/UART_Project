module uart_rx #(parameter DATA_BITS = 8)
(
    input wire clk,
    input wire rst,
    input wire baud_tick,
    input wire rx,

    output reg [DATA_BITS-1:0] rx_data,
    output reg rx_done,
    output reg rx_busy
);

    //------------------------------------------------
    // FSM States
    //------------------------------------------------
    localparam IDLE  = 2'b00;
    localparam START = 2'b01;
    localparam DATA  = 2'b10;
    localparam STOP  = 2'b11;

    //------------------------------------------------
    // Registers
    //------------------------------------------------
    reg [1:0] state;
    reg [DATA_BITS-1:0] shift_register;
    reg [2:0] bit_counter;

    //------------------------------------------------
    // UART Receiver FSM
    //------------------------------------------------
    always @(posedge clk)
    begin

        if(rst)
        begin
            state <= IDLE;
            shift_register <= 8'd0;
            bit_counter <= 3'd0;
            rx_data <= 8'd0;
            rx_done <= 1'b0;
            rx_busy <= 1'b0;
        end

        else
        begin

            case(state)

            //----------------------------------------
            // IDLE
            //----------------------------------------
            IDLE:
            begin
                rx_done <= 1'b0;
                rx_busy <= 1'b0;

                if(rx == 1'b0)
                begin
                    bit_counter <= 3'd0;
                    rx_busy <= 1'b1;
                    state <= START;
                end
            end

            //----------------------------------------
            // START
            //----------------------------------------
            START:
            begin
                rx_busy <= 1'b1;

                if(baud_tick)
                begin
                    state <= DATA;
                end
            end

            //----------------------------------------
            // DATA
            //----------------------------------------
            DATA:
            begin
                rx_busy <= 1'b1;

                if(baud_tick)
                begin
                    // Receive one serial bit
                    shift_register <= {rx, shift_register[DATA_BITS-1:1]};

                    if(bit_counter == DATA_BITS-1)
                    begin
                        state <= STOP;
                    end

                    bit_counter <= bit_counter + 1'b1;
                end
            end

            //----------------------------------------
            // STOP
            //----------------------------------------
            STOP:
            begin
                rx_busy <= 1'b1;

                if(baud_tick)
                begin
                    if(rx == 1'b1)
                    begin
                        rx_data <= shift_register;
                        rx_done <= 1'b1;
                    end

                    rx_busy <= 1'b0;
                    state <= IDLE;
                end
            end

            default:
                state <= IDLE;

            endcase

        end

    end

endmodule