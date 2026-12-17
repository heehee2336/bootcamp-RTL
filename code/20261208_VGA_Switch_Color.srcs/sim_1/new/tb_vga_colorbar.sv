`timescale 1ns / 1ps

module tb_VGA_colorbar ();

    logic       clk;
    logic       reset;
    logic       h_sync;
    logic       v_sync;
    logic [3:0] port_red;
    logic [3:0] port_green;
    logic [3:0] port_blue;

    initial clk = 0;
    always #5 clk = ~clk;

    top_VGA_ColorBar dut (.*);

    initial begin
        reset = 1;
        repeat (5) @(posedge clk);
        reset = 0;
        @(posedge clk);

    end

endmodule