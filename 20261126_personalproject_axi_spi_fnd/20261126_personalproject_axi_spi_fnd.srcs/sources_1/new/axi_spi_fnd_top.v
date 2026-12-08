`timescale 1ns / 1ps

//==============================================================================
// axi_spi_fnd_top
//   axi_master  --(AXI4-Lite)-->  axi_spi_peripheral  --(SPI)-->  spi_fnd_controller
//
//   Register map (axi_spi_peripheral)
//     0x0 : SR  (R)  [0] busy, [1] done
//     0x4 : TDR (W)  [7:0] tx data  (write -> SPI transfer start)
//     0x8 : RDR (R)  [7:0] rx data
//     0xC : BRR (RW)
//
//   Usage: addr=0x4, wdata=value(0~255), write=1, transfer=1 (1clk pulse)
//          -> value is shown on 4-digit FND
//==============================================================================
module axi_spi_fnd_top (
    input  wire        clk,
    input  wire        rst_n,
    // axi_master internal (user) interface
    input  wire        transfer,
    input  wire        write,
    input  wire [31:0] addr,
    input  wire [31:0] wdata,
    output wire [31:0] rdata,
    output wire        ready,
    // FND
    output wire [ 3:0] fnd_com,
    output wire [ 7:0] fnd_data
);

    localparam integer C_S_AXI_DATA_WIDTH = 32;
    localparam integer C_S_AXI_ADDR_WIDTH = 4;

    // AXI4-Lite bus
    wire [31:0] w_awaddr;
    wire        w_awvalid;
    wire        w_awready;
    wire [31:0] w_wdata;
    wire        w_wvalid;
    wire        w_wready;
    wire [ 1:0] w_bresp;
    wire        w_bvalid;
    wire        w_bready;
    wire [31:0] w_araddr;
    wire        w_arvalid;
    wire        w_arready;
    wire [31:0] w_rdata;
    wire        w_rvalid;
    wire        w_rready;
    wire [ 1:0] w_rresp;

    // SPI bus
    wire        w_sclk;
    wire        w_mosi;
    wire        w_miso;
    wire        w_ss_n;

    // 1. AXI4-Lite Master
    axi_master U_AXI_MASTER (
        .ACLK    (clk),
        .ARESETn (rst_n),
        .AWADDR  (w_awaddr),
        .AWVALID (w_awvalid),
        .AWREADY (w_awready),
        .WDATA   (w_wdata),
        .WVALID  (w_wvalid),
        .WREADY  (w_wready),
        .BRESP   (w_bresp),
        .BVALID  (w_bvalid),
        .BREADY  (w_bready),
        .ARADDR  (w_araddr),
        .ARVALID (w_arvalid),
        .ARREADY (w_arready),
        .RDATA   (w_rdata),
        .RVALID  (w_rvalid),
        .RREADY  (w_rready),
        .RRESP   (w_rresp),
        .transfer(transfer),
        .ready   (ready),
        .addr    (addr),
        .wdata   (wdata),
        .rdata   (rdata),
        .write   (write)
    );

    // 2. AXI4-Lite Slave + SPI Master
    axi_spi_peripheral #(
        .C_S_AXI_DATA_WIDTH(C_S_AXI_DATA_WIDTH),
        .C_S_AXI_ADDR_WIDTH(C_S_AXI_ADDR_WIDTH)
    ) U_AXI_SPI_PERIPHERAL (
        .sclk         (w_sclk),
        .mosi         (w_mosi),
        .miso         (w_miso),
        .ss_n         (w_ss_n),
        .S_AXI_ACLK   (clk),
        .S_AXI_ARESETN(rst_n),
        .S_AXI_AWADDR (w_awaddr[C_S_AXI_ADDR_WIDTH-1:0]),
        .S_AXI_AWPROT (3'b000),
        .S_AXI_AWVALID(w_awvalid),
        .S_AXI_AWREADY(w_awready),
        .S_AXI_WDATA  (w_wdata),
        .S_AXI_WSTRB  (4'b1111),
        .S_AXI_WVALID (w_wvalid),
        .S_AXI_WREADY (w_wready),
        .S_AXI_BRESP  (w_bresp),
        .S_AXI_BVALID (w_bvalid),
        .S_AXI_BREADY (w_bready),
        .S_AXI_ARADDR (w_araddr[C_S_AXI_ADDR_WIDTH-1:0]),
        .S_AXI_ARPROT (3'b000),
        .S_AXI_ARVALID(w_arvalid),
        .S_AXI_ARREADY(w_arready),
        .S_AXI_RDATA  (w_rdata),
        .S_AXI_RRESP  (w_rresp),
        .S_AXI_RVALID (w_rvalid),
        .S_AXI_RREADY (w_rready)
    );

    // 3. SPI Slave + FND Controller
    spi_fnd_controller U_SPI_FND_CONTROLLER (
        .clk     (clk),
        .rst_n   (rst_n),
        .sclk    (w_sclk),
        .mosi    (w_mosi),
        .miso    (w_miso),
        .ss_n    (w_ss_n),
        .fnd_com (fnd_com),
        .fnd_data(fnd_data)
    );

endmodule
