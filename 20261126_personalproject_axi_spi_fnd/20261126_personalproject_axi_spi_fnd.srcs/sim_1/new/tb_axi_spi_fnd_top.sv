`timescale 1ns/1ps
module tb_axi_spi_fnd_top;
  logic clk=0, rst_n=0, transfer=0, write=0; logic [31:0] addr=0, wdata=0, rdata; logic ready;
  logic [3:0] fnd_com; logic [7:0] fnd_data;
  axi_spi_fnd_top dut(.*);
  always #5 clk=~clk;
  task automatic axi_wr(input [31:0] a, d);
    @(posedge clk); addr<=a; wdata<=d; write<=1; transfer<=1;
    @(posedge clk); transfer<=0;
    wait(ready); @(posedge clk); write<=0;
  endtask
  task automatic axi_rd(input [31:0] a, output [31:0] d);
    @(posedge clk); addr<=a; write<=0; transfer<=1;
    @(posedge clk); transfer<=0;
    while(!ready) @(posedge clk); d=rdata;
  endtask
  logic [31:0] r;
  initial begin
    repeat(10) @(posedge clk); rst_n=1; repeat(5) @(posedge clk);
    axi_wr(32'h4, 32'd123); repeat(300) @(posedge clk);
    $display("fnd_num=%0d (exp 123)", dut.U_SPI_FND_CONTROLLER.fnd_num);
    axi_rd(32'h0, r); $display("SR=%h", r);
    axi_wr(32'h4, 32'd45); repeat(300) @(posedge clk);
    $display("fnd_num=%0d (exp 45)", dut.U_SPI_FND_CONTROLLER.fnd_num);
    wait(fnd_com==4'b1110); #100 $display("digit0 fnd_data=%h (exp 92 = '5')", fnd_data);
    $finish;
  end
endmodule
