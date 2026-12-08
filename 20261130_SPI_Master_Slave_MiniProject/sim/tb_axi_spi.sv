`timescale 1ns / 1ps

module tb_axi_spi ();
    parameter integer C_S00_AXI_DATA_WIDTH = 32;
    parameter integer C_S00_AXI_ADDR_WIDTH = 4;

    // SPI signals
    logic sclk;
    logic mosi;
    logic miso;
    logic ss_n;

    // AXI4-Lite signals
    logic s00_axi_aclk;
    logic s00_axi_aresetn;
    logic [C_S00_AXI_ADDR_WIDTH-1 : 0] s00_axi_awaddr;
    logic [2 : 0] s00_axi_awprot;
    logic s00_axi_awvalid;
    logic s00_axi_awready;
    logic [C_S00_AXI_DATA_WIDTH-1 : 0] s00_axi_wdata;
    logic [(C_S00_AXI_DATA_WIDTH/8)-1 : 0] s00_axi_wstrb;
    logic s00_axi_wvalid;
    logic s00_axi_wready;
    logic [1 : 0] s00_axi_bresp;
    logic s00_axi_bvalid;
    logic s00_axi_bready;
    logic [C_S00_AXI_ADDR_WIDTH-1 : 0] s00_axi_araddr;
    logic [2 : 0] s00_axi_arprot;
    logic s00_axi_arvalid;
    logic s00_axi_arready;
    logic [C_S00_AXI_DATA_WIDTH-1 : 0] s00_axi_rdata;
    logic [1 : 0] s00_axi_rresp;
    logic s00_axi_rvalid;
    logic s00_axi_rready;


    axi_spi_fnd_ip_v1_0 #(
        .C_S00_AXI_DATA_WIDTH(C_S00_AXI_DATA_WIDTH),
        .C_S00_AXI_ADDR_WIDTH(C_S00_AXI_ADDR_WIDTH)
    ) dut (
        .*
    );

    initial s00_axi_aclk = 0;
    always #5 s00_axi_aclk = ~s00_axi_aclk;

    logic [C_S00_AXI_DATA_WIDTH : 0] axi_rdata_reg;

    task automatic axi_write(input logic [C_S00_AXI_ADDR_WIDTH-1 : 0] addr,
                             input logic [C_S00_AXI_DATA_WIDTH-1 : 0] wdata);
        @(posedge s00_axi_aclk);
        s00_axi_awaddr  <= addr;
        s00_axi_awvalid <= 1'b1;
        s00_axi_wdata   <= wdata;
        s00_axi_wstrb   <= 4'b1111;
        s00_axi_wvalid  <= 1'b1;
        s00_axi_bready  <= 1'b1;

        wait (s00_axi_awvalid && s00_axi_awready);
        @(posedge s00_axi_aclk);
        s00_axi_awvalid <= 1'b0;

        wait (s00_axi_wvalid && s00_axi_wready);
        @(posedge s00_axi_aclk);
        s00_axi_wvalid <= 1'b0;

        wait (s00_axi_bvalid && s00_axi_bready);
        @(posedge s00_axi_aclk);
        s00_axi_bready <= 1'b0;
    endtask

    task automatic axi_read(input logic [C_S00_AXI_ADDR_WIDTH-1 : 0] addr,
                            output logic [C_S00_AXI_DATA_WIDTH-1 : 0] rdata);
        @(posedge s00_axi_aclk);
        s00_axi_araddr  <= addr;
        s00_axi_arvalid <= 1'b1;
        s00_axi_rready  <= 1'b1;

        wait (s00_axi_arvalid && s00_axi_arready);
        @(posedge s00_axi_aclk);
        s00_axi_arvalid <= 1'b0;

        wait (s00_axi_rvalid && s00_axi_rready);
        rdata = s00_axi_rdata;
        @(posedge s00_axi_aclk);
        s00_axi_rready <= 1'b0;
    endtask

    initial begin
        s00_axi_aresetn = 1'b0;
        s00_axi_awaddr  = '0;
        s00_axi_awprot  = '0;
        s00_axi_awvalid = 1'b0;
        s00_axi_wdata   = '0;
        s00_axi_wstrb   = '0;
        s00_axi_wvalid  = 1'b0;
        s00_axi_bready  = 1'b0;
        s00_axi_araddr  = '0;
        s00_axi_arprot  = '0;
        s00_axi_arvalid = 1'b0;
        s00_axi_rready  = 1'b0;
        miso            = 1'b0;
        axi_rdata_reg   = 32'h0;

        repeat (5) @(posedge s00_axi_aclk);

        s00_axi_aresetn = 1'b1;
        repeat (2) @(posedge s00_axi_aclk);

        // check write logic
        axi_write(4'h4, 32'h0102_00A0);
        repeat (1000) @(posedge s00_axi_aclk);  // default BRR=49 -> SCLK 1MHz, 8bit = ~800clk

        // check read logic
        axi_read(4'h0, axi_rdata_reg);  // read status check
        $display("axi status : %d", axi_rdata_reg[1:0]);
        axi_read(4'h8, axi_rdata_reg);  // read data check
        $display("axi read data : %h", axi_rdata_reg);

        repeat (5) @(posedge s00_axi_aclk);
        $finish;
    end
endmodule
