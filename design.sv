module programmable_pulse_generator #(
    parameter PULSE_WIDTH = 10,   
    parameter PERIOD = 100       
)(
    input  wire clk,
    input  wire rst,
    output reg pulse_out
);

    reg [$clog2(PERIOD):0] counter = 0;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            counter    <= 0;
            pulse_out  <= 0;
        end else begin
            if (counter < PERIOD - 1)
                counter <= counter + 1;
            else
                counter <= 0;

            if (counter < PULSE_WIDTH)
                pulse_out <= 1;
            else
                pulse_out <= 0;
        end
    end

endmodule