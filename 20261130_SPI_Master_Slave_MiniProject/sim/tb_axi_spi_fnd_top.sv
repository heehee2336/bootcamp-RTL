`timescale 1ns/1ps
//==============================================================================
// tb_axi_spi_fnd_top
//   axi_master -> axi_spi_peripheral (BRR clk_div) -> spi_fnd_controller
//   1) default BRR (49, SCLK 1MHz) : send 123
//   2) BRR = 4 (SCLK 10MHz)        : send 45
//==============================================================================
module tb_axi_spi_fnd_top;
  logic clk=0, rst_n=0, transfer=0, write=0; logic [31:0] addr=0, wdata=0, rdata; logic ready;
  logic [3:0] fnd_com; logic [7:0] fnd_data;
  int err_cnt = 0;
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
  // SPI_FND_Write() of the SW driver : write TDR, poll SR.done
  task automatic spi_fnd_write(input [7:0] v);
    logic [31:0] sr;
    int t = 0;
    axi_wr(32'h4, {24'h0, v});
    do begin
      axi_rd(32'h0, sr);
      t++;
    end while (!sr[1] && t < 1000);
    if (!sr[1]) begin $display("FAIL : SR.done timeout"); err_cnt++; end
    repeat(20) @(posedge clk);   // slave latch
  endtask
  task automatic check(input [7:0] exp);
    if (dut.U_SPI_FND_CONTROLLER.fnd_num !== exp) begin
      $display("FAIL : fnd_num=%0d (exp %0d)", dut.U_SPI_FND_CONTROLLER.fnd_num, exp); err_cnt++;
    end else $display("PASS : fnd_num=%0d", exp);
  endtask
  logic [31:0] r;
  initial begin
    repeat(10) @(posedge clk); rst_n=1; repeat(5) @(posedge clk);
    axi_rd(32'hC, r); $display("BRR reset value = %0d (exp 49)", r);
    if (r != 49) err_cnt++;
    spi_fnd_write(8'd123); check(8'd123);
    axi_rd(32'h0, r); $display("SR=%h", r);
    axi_wr(32'hC, 32'd4);                       // SCLK 10MHz
    spi_fnd_write(8'd45);  check(8'd45);
    wait(fnd_com==4'b1110); #100 $display("digit0 fnd_data=%h (exp 92 = '5')", fnd_data);
    if (fnd_data !== 8'h92) err_cnt++;
    if (err_cnt == 0) $display("==== ALL TESTS PASSED ====");
    else              $display("==== TEST FAILED : %0d errors ====", err_cnt);
    $finish;
  end
endmodule
