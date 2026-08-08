`timescale 1ns/1ps

module sequence_detector_tb;

reg clk;
reg rst;
reg din;
wire detected;

// Instantiate DUT
sequence_detector uut (
    .clk(clk),
    .rst(rst),
    .din(din),
    .detected(detected)
);

// Clock generation
always #5 clk = ~clk;

initial begin

    $dumpfile("sequence_detector.vcd");
    $dumpvars(0, sequence_detector_tb);

    clk = 0;
    rst = 1;
    din = 0;

    #20;
    rst = 0;

    // Input sequence: 1 0 1 1 (Detected)
    #10 din = 1;
    #10 din = 0;
    #10 din = 1;
    #10 din = 1;

    // More bits: 0 1 1
    #10 din = 0;
    #10 din = 1;
    #10 din = 1;

    #20;

    $finish;
end

initial begin
    $display("--------------------------------------------");
    $display("Time\tInput\tDetected");
    $display("--------------------------------------------");

    $monitor("%0t\t%b\t%b", $time, din, detected);
end

endmodule