module tb_programmable_pulse_generator;

reg clk = 0;
reg rst = 1;
wire pulse_out;

localparam PULSE_WIDTH = 5;
localparam PERIOD = 20;

programmable_pulse_generator #(
    .PULSE_WIDTH(PULSE_WIDTH),
    .PERIOD(PERIOD)
) uut (
    .clk(clk),
    .rst(rst),
    .pulse_out(pulse_out)
);

always #5 clk = ~clk;  

initial begin
    $dumpfile("pulse.vcd");
    $dumpvars;

    #20 rst = 0;  
    #200 $finish;
end

endmodule