// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Mon Nov 30 12:21:03 2026
// Host        : DESKTOP-7CFQ9ND running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               d:/LeeSH/RTL/20261129_20261130_SPI_Master_Slave_miniproject_build/vivado/spi_master_mb/spi_master_mb.gen/sources_1/bd/design_1/ip/design_1_axi_spi_fnd_ip_0_0/design_1_axi_spi_fnd_ip_0_0_sim_netlist.v
// Design      : design_1_axi_spi_fnd_ip_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_axi_spi_fnd_ip_0_0,axi_spi_fnd_ip_v1_0,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* X_CORE_INFO = "axi_spi_fnd_ip_v1_0,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module design_1_axi_spi_fnd_ip_0_0
   (sclk,
    mosi,
    miso,
    ss_n,
    s00_axi_aclk,
    s00_axi_aresetn,
    s00_axi_awaddr,
    s00_axi_awprot,
    s00_axi_awvalid,
    s00_axi_awready,
    s00_axi_wdata,
    s00_axi_wstrb,
    s00_axi_wvalid,
    s00_axi_wready,
    s00_axi_bresp,
    s00_axi_bvalid,
    s00_axi_bready,
    s00_axi_araddr,
    s00_axi_arprot,
    s00_axi_arvalid,
    s00_axi_arready,
    s00_axi_rdata,
    s00_axi_rresp,
    s00_axi_rvalid,
    s00_axi_rready);
  output sclk;
  output mosi;
  input miso;
  output ss_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 S00_AXI_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI_CLK, ASSOCIATED_BUSIF S00_AXI, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input s00_axi_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 S00_AXI_RST RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s00_axi_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR" *) input [3:0]s00_axi_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT" *) input [2:0]s00_axi_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID" *) input s00_axi_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY" *) output s00_axi_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WDATA" *) input [31:0]s00_axi_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB" *) input [3:0]s00_axi_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WVALID" *) input s00_axi_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI WREADY" *) output s00_axi_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BRESP" *) output [1:0]s00_axi_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BVALID" *) output s00_axi_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI BREADY" *) input s00_axi_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR" *) input [3:0]s00_axi_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT" *) input [2:0]s00_axi_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID" *) input s00_axi_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY" *) output s00_axi_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RDATA" *) output [31:0]s00_axi_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RRESP" *) output [1:0]s00_axi_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RVALID" *) output s00_axi_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RREADY" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 4, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 4, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input s00_axi_rready;

  wire \<const0> ;
  wire miso;
  wire mosi;
  wire s00_axi_aclk;
  wire [3:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arready;
  wire s00_axi_arvalid;
  wire [3:0]s00_axi_awaddr;
  wire s00_axi_awready;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [31:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wready;
  wire [3:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire sclk;
  wire ss_n;

  assign s00_axi_bresp[1] = \<const0> ;
  assign s00_axi_bresp[0] = \<const0> ;
  assign s00_axi_rresp[1] = \<const0> ;
  assign s00_axi_rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  design_1_axi_spi_fnd_ip_0_0_axi_spi_fnd_ip_v1_0 inst
       (.miso(miso),
        .mosi(mosi),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr[3:2]),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arready(s00_axi_arready),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr[3:2]),
        .s00_axi_awready(s00_axi_awready),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata(s00_axi_rdata),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_rvalid(s00_axi_rvalid),
        .s00_axi_wdata(s00_axi_wdata),
        .s00_axi_wready(s00_axi_wready),
        .s00_axi_wstrb(s00_axi_wstrb),
        .s00_axi_wvalid(s00_axi_wvalid),
        .sclk(sclk),
        .ss_n(ss_n));
endmodule

(* ORIG_REF_NAME = "axi_spi_fnd_ip_v1_0" *) 
module design_1_axi_spi_fnd_ip_0_0_axi_spi_fnd_ip_v1_0
   (s00_axi_awready,
    s00_axi_wready,
    s00_axi_arready,
    s00_axi_rdata,
    s00_axi_rvalid,
    s00_axi_bvalid,
    sclk,
    mosi,
    ss_n,
    s00_axi_aclk,
    s00_axi_awaddr,
    s00_axi_wvalid,
    s00_axi_awvalid,
    s00_axi_araddr,
    s00_axi_arvalid,
    s00_axi_wdata,
    miso,
    s00_axi_aresetn,
    s00_axi_wstrb,
    s00_axi_bready,
    s00_axi_rready);
  output s00_axi_awready;
  output s00_axi_wready;
  output s00_axi_arready;
  output [31:0]s00_axi_rdata;
  output s00_axi_rvalid;
  output s00_axi_bvalid;
  output sclk;
  output mosi;
  output ss_n;
  input s00_axi_aclk;
  input [1:0]s00_axi_awaddr;
  input s00_axi_wvalid;
  input s00_axi_awvalid;
  input [1:0]s00_axi_araddr;
  input s00_axi_arvalid;
  input [31:0]s00_axi_wdata;
  input miso;
  input s00_axi_aresetn;
  input [3:0]s00_axi_wstrb;
  input s00_axi_bready;
  input s00_axi_rready;

  wire axi_spi_fnd_ip_v1_0_S00_AXI_inst_n_1;
  wire busy_r;
  wire done_r;
  wire miso;
  wire mosi;
  wire s00_axi_aclk;
  wire [1:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arready;
  wire s00_axi_arvalid;
  wire [1:0]s00_axi_awaddr;
  wire s00_axi_awready;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [31:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wready;
  wire [3:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire sclk;
  wire [7:0]spi_brr;
  wire [7:0]spi_rdr;
  wire [7:0]spi_tdr;
  wire ss_n;
  wire w_start;

  design_1_axi_spi_fnd_ip_0_0_spi_master U_SPI_MASTER
       (.E(done_r),
        .Q(spi_tdr),
        .busy_r(busy_r),
        .\clk_div_r_reg[7]_0 (spi_brr),
        .miso(miso),
        .mosi(mosi),
        .\rx_data_r_reg[7]_0 (spi_rdr),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .sclk(sclk),
        .sclk_r_reg_0(axi_spi_fnd_ip_v1_0_S00_AXI_inst_n_1),
        .ss_n(ss_n),
        .w_start(w_start));
  design_1_axi_spi_fnd_ip_0_0_axi_spi_fnd_ip_v1_0_S00_AXI axi_spi_fnd_ip_v1_0_S00_AXI_inst
       (.D(spi_rdr),
        .E(done_r),
        .Q(spi_tdr),
        .axi_arready_reg_0(s00_axi_arready),
        .axi_awready_reg_0(s00_axi_awready),
        .axi_wready_reg_0(s00_axi_wready),
        .busy_r(busy_r),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_aresetn_0(axi_spi_fnd_ip_v1_0_S00_AXI_inst_n_1),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata(s00_axi_rdata),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_rvalid(s00_axi_rvalid),
        .s00_axi_wdata(s00_axi_wdata),
        .s00_axi_wstrb(s00_axi_wstrb),
        .s00_axi_wvalid(s00_axi_wvalid),
        .\spi_brr_reg[7]_0 (spi_brr),
        .w_start(w_start));
endmodule

(* ORIG_REF_NAME = "axi_spi_fnd_ip_v1_0_S00_AXI" *) 
module design_1_axi_spi_fnd_ip_0_0_axi_spi_fnd_ip_v1_0_S00_AXI
   (axi_awready_reg_0,
    s00_axi_aresetn_0,
    axi_wready_reg_0,
    axi_arready_reg_0,
    s00_axi_bvalid,
    w_start,
    s00_axi_rvalid,
    Q,
    \spi_brr_reg[7]_0 ,
    s00_axi_rdata,
    s00_axi_aclk,
    busy_r,
    s00_axi_awvalid,
    s00_axi_wvalid,
    s00_axi_aresetn,
    s00_axi_wstrb,
    s00_axi_bready,
    s00_axi_arvalid,
    s00_axi_rready,
    s00_axi_awaddr,
    s00_axi_araddr,
    s00_axi_wdata,
    E,
    D);
  output axi_awready_reg_0;
  output s00_axi_aresetn_0;
  output axi_wready_reg_0;
  output axi_arready_reg_0;
  output s00_axi_bvalid;
  output w_start;
  output s00_axi_rvalid;
  output [7:0]Q;
  output [7:0]\spi_brr_reg[7]_0 ;
  output [31:0]s00_axi_rdata;
  input s00_axi_aclk;
  input busy_r;
  input s00_axi_awvalid;
  input s00_axi_wvalid;
  input s00_axi_aresetn;
  input [3:0]s00_axi_wstrb;
  input s00_axi_bready;
  input s00_axi_arvalid;
  input s00_axi_rready;
  input [1:0]s00_axi_awaddr;
  input [1:0]s00_axi_araddr;
  input [31:0]s00_axi_wdata;
  input [0:0]E;
  input [7:0]D;

  wire [7:0]D;
  wire [0:0]E;
  wire [7:0]Q;
  wire aw_en_i_1_n_0;
  wire aw_en_reg_n_0;
  wire [3:2]axi_araddr;
  wire \axi_araddr[2]_i_1_n_0 ;
  wire \axi_araddr[3]_i_1_n_0 ;
  wire axi_arready0;
  wire axi_arready_reg_0;
  wire \axi_awaddr[2]_i_1_n_0 ;
  wire \axi_awaddr[3]_i_1_n_0 ;
  wire axi_awready0;
  wire axi_awready_reg_0;
  wire axi_bvalid_i_1_n_0;
  wire axi_rvalid_i_1_n_0;
  wire axi_wready0;
  wire axi_wready_reg_0;
  wire busy_r;
  wire busy_reg;
  wire [1:0]p_0_in;
  wire [31:7]p_1_in;
  wire [31:0]reg_data_out;
  wire s00_axi_aclk;
  wire [1:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_aresetn_0;
  wire s00_axi_arvalid;
  wire [1:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [31:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [31:0]s00_axi_wdata;
  wire [3:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire slv_reg_rden__0;
  wire slv_reg_wren__0;
  wire [31:8]spi_brr;
  wire \spi_brr[15]_i_1_n_0 ;
  wire \spi_brr[23]_i_1_n_0 ;
  wire \spi_brr[31]_i_1_n_0 ;
  wire \spi_brr[7]_i_1_n_0 ;
  wire [7:0]\spi_brr_reg[7]_0 ;
  wire \spi_rdr_reg_n_0_[0] ;
  wire \spi_rdr_reg_n_0_[1] ;
  wire \spi_rdr_reg_n_0_[2] ;
  wire \spi_rdr_reg_n_0_[3] ;
  wire \spi_rdr_reg_n_0_[4] ;
  wire \spi_rdr_reg_n_0_[5] ;
  wire \spi_rdr_reg_n_0_[6] ;
  wire \spi_rdr_reg_n_0_[7] ;
  wire [1:0]spi_sr;
  wire \spi_sr[1]_i_1_n_0 ;
  wire spi_start_reg_i_1_n_0;
  wire [31:8]spi_tdr;
  wire w_start;

  LUT6 #(
    .INIT(64'hF7FFC4CCC4CCC4CC)) 
    aw_en_i_1
       (.I0(s00_axi_awvalid),
        .I1(aw_en_reg_n_0),
        .I2(axi_awready_reg_0),
        .I3(s00_axi_wvalid),
        .I4(s00_axi_bready),
        .I5(s00_axi_bvalid),
        .O(aw_en_i_1_n_0));
  FDSE aw_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(aw_en_i_1_n_0),
        .Q(aw_en_reg_n_0),
        .S(s00_axi_aresetn_0));
  LUT4 #(
    .INIT(16'hFB08)) 
    \axi_araddr[2]_i_1 
       (.I0(s00_axi_araddr[0]),
        .I1(s00_axi_arvalid),
        .I2(axi_arready_reg_0),
        .I3(axi_araddr[2]),
        .O(\axi_araddr[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \axi_araddr[3]_i_1 
       (.I0(s00_axi_araddr[1]),
        .I1(s00_axi_arvalid),
        .I2(axi_arready_reg_0),
        .I3(axi_araddr[3]),
        .O(\axi_araddr[3]_i_1_n_0 ));
  FDRE \axi_araddr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[2]_i_1_n_0 ),
        .Q(axi_araddr[2]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_araddr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[3]_i_1_n_0 ),
        .Q(axi_araddr[3]),
        .R(s00_axi_aresetn_0));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h2)) 
    axi_arready_i_1
       (.I0(s00_axi_arvalid),
        .I1(axi_arready_reg_0),
        .O(axi_arready0));
  FDRE axi_arready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_arready0),
        .Q(axi_arready_reg_0),
        .R(s00_axi_aresetn_0));
  LUT6 #(
    .INIT(64'hFBFFFFFF08000000)) 
    \axi_awaddr[2]_i_1 
       (.I0(s00_axi_awaddr[0]),
        .I1(s00_axi_wvalid),
        .I2(axi_awready_reg_0),
        .I3(aw_en_reg_n_0),
        .I4(s00_axi_awvalid),
        .I5(p_0_in[0]),
        .O(\axi_awaddr[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFBFFFFFF08000000)) 
    \axi_awaddr[3]_i_1 
       (.I0(s00_axi_awaddr[1]),
        .I1(s00_axi_wvalid),
        .I2(axi_awready_reg_0),
        .I3(aw_en_reg_n_0),
        .I4(s00_axi_awvalid),
        .I5(p_0_in[1]),
        .O(\axi_awaddr[3]_i_1_n_0 ));
  FDRE \axi_awaddr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[2]_i_1_n_0 ),
        .Q(p_0_in[0]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_awaddr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[3]_i_1_n_0 ),
        .Q(p_0_in[1]),
        .R(s00_axi_aresetn_0));
  LUT4 #(
    .INIT(16'h2000)) 
    axi_awready_i_1
       (.I0(s00_axi_wvalid),
        .I1(axi_awready_reg_0),
        .I2(aw_en_reg_n_0),
        .I3(s00_axi_awvalid),
        .O(axi_awready0));
  FDRE axi_awready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_awready0),
        .Q(axi_awready_reg_0),
        .R(s00_axi_aresetn_0));
  LUT6 #(
    .INIT(64'h0000FFFF80008000)) 
    axi_bvalid_i_1
       (.I0(s00_axi_awvalid),
        .I1(s00_axi_wvalid),
        .I2(axi_awready_reg_0),
        .I3(axi_wready_reg_0),
        .I4(s00_axi_bready),
        .I5(s00_axi_bvalid),
        .O(axi_bvalid_i_1_n_0));
  FDRE axi_bvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_bvalid_i_1_n_0),
        .Q(s00_axi_bvalid),
        .R(s00_axi_aresetn_0));
  LUT6 #(
    .INIT(64'hF0AAFFCCF0AA00CC)) 
    \axi_rdata[0]_i_1 
       (.I0(Q[0]),
        .I1(spi_sr[0]),
        .I2(\spi_brr_reg[7]_0 [0]),
        .I3(axi_araddr[3]),
        .I4(axi_araddr[2]),
        .I5(\spi_rdr_reg_n_0_[0] ),
        .O(reg_data_out[0]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[10]_i_1 
       (.I0(spi_tdr[10]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[10]),
        .O(reg_data_out[10]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[11]_i_1 
       (.I0(spi_tdr[11]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[11]),
        .O(reg_data_out[11]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[12]_i_1 
       (.I0(spi_tdr[12]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[12]),
        .O(reg_data_out[12]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[13]_i_1 
       (.I0(spi_tdr[13]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[13]),
        .O(reg_data_out[13]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[14]_i_1 
       (.I0(spi_tdr[14]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[14]),
        .O(reg_data_out[14]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[15]_i_1 
       (.I0(spi_tdr[15]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[15]),
        .O(reg_data_out[15]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[16]_i_1 
       (.I0(spi_tdr[16]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[16]),
        .O(reg_data_out[16]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[17]_i_1 
       (.I0(spi_tdr[17]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[17]),
        .O(reg_data_out[17]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[18]_i_1 
       (.I0(spi_tdr[18]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[18]),
        .O(reg_data_out[18]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[19]_i_1 
       (.I0(spi_tdr[19]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[19]),
        .O(reg_data_out[19]));
  LUT6 #(
    .INIT(64'hF0AAFFCCF0AA00CC)) 
    \axi_rdata[1]_i_1 
       (.I0(Q[1]),
        .I1(spi_sr[1]),
        .I2(\spi_brr_reg[7]_0 [1]),
        .I3(axi_araddr[3]),
        .I4(axi_araddr[2]),
        .I5(\spi_rdr_reg_n_0_[1] ),
        .O(reg_data_out[1]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[20]_i_1 
       (.I0(spi_tdr[20]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[20]),
        .O(reg_data_out[20]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[21]_i_1 
       (.I0(spi_tdr[21]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[21]),
        .O(reg_data_out[21]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[22]_i_1 
       (.I0(spi_tdr[22]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[22]),
        .O(reg_data_out[22]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[23]_i_1 
       (.I0(spi_tdr[23]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[23]),
        .O(reg_data_out[23]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[24]_i_1 
       (.I0(spi_tdr[24]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[24]),
        .O(reg_data_out[24]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[25]_i_1 
       (.I0(spi_tdr[25]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[25]),
        .O(reg_data_out[25]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[26]_i_1 
       (.I0(spi_tdr[26]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[26]),
        .O(reg_data_out[26]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[27]_i_1 
       (.I0(spi_tdr[27]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[27]),
        .O(reg_data_out[27]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[28]_i_1 
       (.I0(spi_tdr[28]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[28]),
        .O(reg_data_out[28]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[29]_i_1 
       (.I0(spi_tdr[29]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[29]),
        .O(reg_data_out[29]));
  LUT5 #(
    .INIT(32'hCAF0CA00)) 
    \axi_rdata[2]_i_1 
       (.I0(Q[2]),
        .I1(\spi_brr_reg[7]_0 [2]),
        .I2(axi_araddr[3]),
        .I3(axi_araddr[2]),
        .I4(\spi_rdr_reg_n_0_[2] ),
        .O(reg_data_out[2]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[30]_i_1 
       (.I0(spi_tdr[30]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[30]),
        .O(reg_data_out[30]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[31]_i_1 
       (.I0(spi_tdr[31]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[31]),
        .O(reg_data_out[31]));
  LUT5 #(
    .INIT(32'hCAF0CA00)) 
    \axi_rdata[3]_i_1 
       (.I0(Q[3]),
        .I1(\spi_brr_reg[7]_0 [3]),
        .I2(axi_araddr[3]),
        .I3(axi_araddr[2]),
        .I4(\spi_rdr_reg_n_0_[3] ),
        .O(reg_data_out[3]));
  LUT5 #(
    .INIT(32'hCAF0CA00)) 
    \axi_rdata[4]_i_1 
       (.I0(Q[4]),
        .I1(\spi_brr_reg[7]_0 [4]),
        .I2(axi_araddr[3]),
        .I3(axi_araddr[2]),
        .I4(\spi_rdr_reg_n_0_[4] ),
        .O(reg_data_out[4]));
  LUT5 #(
    .INIT(32'hCAF0CA00)) 
    \axi_rdata[5]_i_1 
       (.I0(Q[5]),
        .I1(\spi_brr_reg[7]_0 [5]),
        .I2(axi_araddr[3]),
        .I3(axi_araddr[2]),
        .I4(\spi_rdr_reg_n_0_[5] ),
        .O(reg_data_out[5]));
  LUT5 #(
    .INIT(32'hCAF0CA00)) 
    \axi_rdata[6]_i_1 
       (.I0(Q[6]),
        .I1(\spi_brr_reg[7]_0 [6]),
        .I2(axi_araddr[3]),
        .I3(axi_araddr[2]),
        .I4(\spi_rdr_reg_n_0_[6] ),
        .O(reg_data_out[6]));
  LUT5 #(
    .INIT(32'hCAF0CA00)) 
    \axi_rdata[7]_i_1 
       (.I0(Q[7]),
        .I1(\spi_brr_reg[7]_0 [7]),
        .I2(axi_araddr[3]),
        .I3(axi_araddr[2]),
        .I4(\spi_rdr_reg_n_0_[7] ),
        .O(reg_data_out[7]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[8]_i_1 
       (.I0(spi_tdr[8]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[8]),
        .O(reg_data_out[8]));
  LUT4 #(
    .INIT(16'hC808)) 
    \axi_rdata[9]_i_1 
       (.I0(spi_tdr[9]),
        .I1(axi_araddr[2]),
        .I2(axi_araddr[3]),
        .I3(spi_brr[9]),
        .O(reg_data_out[9]));
  FDRE \axi_rdata_reg[0] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[0]),
        .Q(s00_axi_rdata[0]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[10] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[10]),
        .Q(s00_axi_rdata[10]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[11] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[11]),
        .Q(s00_axi_rdata[11]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[12] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[12]),
        .Q(s00_axi_rdata[12]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[13] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[13]),
        .Q(s00_axi_rdata[13]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[14] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[14]),
        .Q(s00_axi_rdata[14]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[15] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[15]),
        .Q(s00_axi_rdata[15]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[16] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[16]),
        .Q(s00_axi_rdata[16]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[17] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[17]),
        .Q(s00_axi_rdata[17]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[18] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[18]),
        .Q(s00_axi_rdata[18]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[19] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[19]),
        .Q(s00_axi_rdata[19]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[1] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[1]),
        .Q(s00_axi_rdata[1]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[20] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[20]),
        .Q(s00_axi_rdata[20]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[21] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[21]),
        .Q(s00_axi_rdata[21]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[22] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[22]),
        .Q(s00_axi_rdata[22]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[23] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[23]),
        .Q(s00_axi_rdata[23]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[24] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[24]),
        .Q(s00_axi_rdata[24]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[25] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[25]),
        .Q(s00_axi_rdata[25]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[26] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[26]),
        .Q(s00_axi_rdata[26]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[27] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[27]),
        .Q(s00_axi_rdata[27]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[28] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[28]),
        .Q(s00_axi_rdata[28]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[29] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[29]),
        .Q(s00_axi_rdata[29]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[2] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[2]),
        .Q(s00_axi_rdata[2]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[30] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[30]),
        .Q(s00_axi_rdata[30]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[31] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[31]),
        .Q(s00_axi_rdata[31]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[3] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[3]),
        .Q(s00_axi_rdata[3]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[4] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[4]),
        .Q(s00_axi_rdata[4]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[5] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[5]),
        .Q(s00_axi_rdata[5]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[6] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[6]),
        .Q(s00_axi_rdata[6]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[7] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[7]),
        .Q(s00_axi_rdata[7]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[8] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[8]),
        .Q(s00_axi_rdata[8]),
        .R(s00_axi_aresetn_0));
  FDRE \axi_rdata_reg[9] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden__0),
        .D(reg_data_out[9]),
        .Q(s00_axi_rdata[9]),
        .R(s00_axi_aresetn_0));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h08F8)) 
    axi_rvalid_i_1
       (.I0(axi_arready_reg_0),
        .I1(s00_axi_arvalid),
        .I2(s00_axi_rvalid),
        .I3(s00_axi_rready),
        .O(axi_rvalid_i_1_n_0));
  FDRE axi_rvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_rvalid_i_1_n_0),
        .Q(s00_axi_rvalid),
        .R(s00_axi_aresetn_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    axi_wready_i_1
       (.I0(s00_axi_awvalid),
        .I1(s00_axi_wvalid),
        .I2(axi_wready_reg_0),
        .I3(aw_en_reg_n_0),
        .O(axi_wready0));
  FDRE axi_wready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_wready0),
        .Q(axi_wready_reg_0),
        .R(s00_axi_aresetn_0));
  FDRE busy_reg_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(busy_r),
        .Q(busy_reg),
        .R(s00_axi_aresetn_0));
  LUT1 #(
    .INIT(2'h1)) 
    sclk_r_i_2
       (.I0(s00_axi_aresetn),
        .O(s00_axi_aresetn_0));
  LUT3 #(
    .INIT(8'h20)) 
    slv_reg_rden
       (.I0(s00_axi_arvalid),
        .I1(s00_axi_rvalid),
        .I2(axi_arready_reg_0),
        .O(slv_reg_rden__0));
  LUT4 #(
    .INIT(16'h8000)) 
    \spi_brr[15]_i_1 
       (.I0(slv_reg_wren__0),
        .I1(s00_axi_wstrb[1]),
        .I2(p_0_in[0]),
        .I3(p_0_in[1]),
        .O(\spi_brr[15]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \spi_brr[23]_i_1 
       (.I0(slv_reg_wren__0),
        .I1(s00_axi_wstrb[2]),
        .I2(p_0_in[0]),
        .I3(p_0_in[1]),
        .O(\spi_brr[23]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \spi_brr[31]_i_1 
       (.I0(slv_reg_wren__0),
        .I1(s00_axi_wstrb[3]),
        .I2(p_0_in[0]),
        .I3(p_0_in[1]),
        .O(\spi_brr[31]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \spi_brr[31]_i_2 
       (.I0(axi_wready_reg_0),
        .I1(axi_awready_reg_0),
        .I2(s00_axi_awvalid),
        .I3(s00_axi_wvalid),
        .O(slv_reg_wren__0));
  LUT4 #(
    .INIT(16'h8000)) 
    \spi_brr[7]_i_1 
       (.I0(slv_reg_wren__0),
        .I1(s00_axi_wstrb[0]),
        .I2(p_0_in[0]),
        .I3(p_0_in[1]),
        .O(\spi_brr[7]_i_1_n_0 ));
  FDSE \spi_brr_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[7]_i_1_n_0 ),
        .D(s00_axi_wdata[0]),
        .Q(\spi_brr_reg[7]_0 [0]),
        .S(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[15]_i_1_n_0 ),
        .D(s00_axi_wdata[10]),
        .Q(spi_brr[10]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[15]_i_1_n_0 ),
        .D(s00_axi_wdata[11]),
        .Q(spi_brr[11]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[15]_i_1_n_0 ),
        .D(s00_axi_wdata[12]),
        .Q(spi_brr[12]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[15]_i_1_n_0 ),
        .D(s00_axi_wdata[13]),
        .Q(spi_brr[13]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[15]_i_1_n_0 ),
        .D(s00_axi_wdata[14]),
        .Q(spi_brr[14]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[15]_i_1_n_0 ),
        .D(s00_axi_wdata[15]),
        .Q(spi_brr[15]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[16] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[23]_i_1_n_0 ),
        .D(s00_axi_wdata[16]),
        .Q(spi_brr[16]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[17] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[23]_i_1_n_0 ),
        .D(s00_axi_wdata[17]),
        .Q(spi_brr[17]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[18] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[23]_i_1_n_0 ),
        .D(s00_axi_wdata[18]),
        .Q(spi_brr[18]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[19] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[23]_i_1_n_0 ),
        .D(s00_axi_wdata[19]),
        .Q(spi_brr[19]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[7]_i_1_n_0 ),
        .D(s00_axi_wdata[1]),
        .Q(\spi_brr_reg[7]_0 [1]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[20] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[23]_i_1_n_0 ),
        .D(s00_axi_wdata[20]),
        .Q(spi_brr[20]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[21] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[23]_i_1_n_0 ),
        .D(s00_axi_wdata[21]),
        .Q(spi_brr[21]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[22] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[23]_i_1_n_0 ),
        .D(s00_axi_wdata[22]),
        .Q(spi_brr[22]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[23] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[23]_i_1_n_0 ),
        .D(s00_axi_wdata[23]),
        .Q(spi_brr[23]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[24] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[31]_i_1_n_0 ),
        .D(s00_axi_wdata[24]),
        .Q(spi_brr[24]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[25] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[31]_i_1_n_0 ),
        .D(s00_axi_wdata[25]),
        .Q(spi_brr[25]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[26] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[31]_i_1_n_0 ),
        .D(s00_axi_wdata[26]),
        .Q(spi_brr[26]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[27] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[31]_i_1_n_0 ),
        .D(s00_axi_wdata[27]),
        .Q(spi_brr[27]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[28] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[31]_i_1_n_0 ),
        .D(s00_axi_wdata[28]),
        .Q(spi_brr[28]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[29] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[31]_i_1_n_0 ),
        .D(s00_axi_wdata[29]),
        .Q(spi_brr[29]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[7]_i_1_n_0 ),
        .D(s00_axi_wdata[2]),
        .Q(\spi_brr_reg[7]_0 [2]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[30] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[31]_i_1_n_0 ),
        .D(s00_axi_wdata[30]),
        .Q(spi_brr[30]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[31] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[31]_i_1_n_0 ),
        .D(s00_axi_wdata[31]),
        .Q(spi_brr[31]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[7]_i_1_n_0 ),
        .D(s00_axi_wdata[3]),
        .Q(\spi_brr_reg[7]_0 [3]),
        .R(s00_axi_aresetn_0));
  FDSE \spi_brr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[7]_i_1_n_0 ),
        .D(s00_axi_wdata[4]),
        .Q(\spi_brr_reg[7]_0 [4]),
        .S(s00_axi_aresetn_0));
  FDSE \spi_brr_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[7]_i_1_n_0 ),
        .D(s00_axi_wdata[5]),
        .Q(\spi_brr_reg[7]_0 [5]),
        .S(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[7]_i_1_n_0 ),
        .D(s00_axi_wdata[6]),
        .Q(\spi_brr_reg[7]_0 [6]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[7]_i_1_n_0 ),
        .D(s00_axi_wdata[7]),
        .Q(\spi_brr_reg[7]_0 [7]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[15]_i_1_n_0 ),
        .D(s00_axi_wdata[8]),
        .Q(spi_brr[8]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_brr_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\spi_brr[15]_i_1_n_0 ),
        .D(s00_axi_wdata[9]),
        .Q(spi_brr[9]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_rdr_reg[0] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[0]),
        .Q(\spi_rdr_reg_n_0_[0] ),
        .R(s00_axi_aresetn_0));
  FDRE \spi_rdr_reg[1] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[1]),
        .Q(\spi_rdr_reg_n_0_[1] ),
        .R(s00_axi_aresetn_0));
  FDRE \spi_rdr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[2]),
        .Q(\spi_rdr_reg_n_0_[2] ),
        .R(s00_axi_aresetn_0));
  FDRE \spi_rdr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[3]),
        .Q(\spi_rdr_reg_n_0_[3] ),
        .R(s00_axi_aresetn_0));
  FDRE \spi_rdr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[4]),
        .Q(\spi_rdr_reg_n_0_[4] ),
        .R(s00_axi_aresetn_0));
  FDRE \spi_rdr_reg[5] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[5]),
        .Q(\spi_rdr_reg_n_0_[5] ),
        .R(s00_axi_aresetn_0));
  FDRE \spi_rdr_reg[6] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[6]),
        .Q(\spi_rdr_reg_n_0_[6] ),
        .R(s00_axi_aresetn_0));
  FDRE \spi_rdr_reg[7] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[7]),
        .Q(\spi_rdr_reg_n_0_[7] ),
        .R(s00_axi_aresetn_0));
  LUT3 #(
    .INIT(8'hBA)) 
    \spi_sr[1]_i_1 
       (.I0(E),
        .I1(w_start),
        .I2(spi_sr[1]),
        .O(\spi_sr[1]_i_1_n_0 ));
  FDRE \spi_sr_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(busy_reg),
        .Q(spi_sr[0]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_sr_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\spi_sr[1]_i_1_n_0 ),
        .Q(spi_sr[1]),
        .R(s00_axi_aresetn_0));
  LUT4 #(
    .INIT(16'h4000)) 
    spi_start_reg_i_1
       (.I0(p_0_in[1]),
        .I1(p_0_in[0]),
        .I2(slv_reg_wren__0),
        .I3(s00_axi_aresetn),
        .O(spi_start_reg_i_1_n_0));
  FDRE spi_start_reg_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(spi_start_reg_i_1_n_0),
        .Q(w_start),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h2000)) 
    \spi_tdr[15]_i_1 
       (.I0(slv_reg_wren__0),
        .I1(p_0_in[1]),
        .I2(s00_axi_wstrb[1]),
        .I3(p_0_in[0]),
        .O(p_1_in[15]));
  LUT4 #(
    .INIT(16'h2000)) 
    \spi_tdr[23]_i_1 
       (.I0(slv_reg_wren__0),
        .I1(p_0_in[1]),
        .I2(s00_axi_wstrb[2]),
        .I3(p_0_in[0]),
        .O(p_1_in[23]));
  LUT4 #(
    .INIT(16'h2000)) 
    \spi_tdr[31]_i_1 
       (.I0(slv_reg_wren__0),
        .I1(p_0_in[1]),
        .I2(s00_axi_wstrb[3]),
        .I3(p_0_in[0]),
        .O(p_1_in[31]));
  LUT4 #(
    .INIT(16'h2000)) 
    \spi_tdr[7]_i_1 
       (.I0(slv_reg_wren__0),
        .I1(p_0_in[1]),
        .I2(s00_axi_wstrb[0]),
        .I3(p_0_in[0]),
        .O(p_1_in[7]));
  FDRE \spi_tdr_reg[0] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[0]),
        .Q(Q[0]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[10] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[10]),
        .Q(spi_tdr[10]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[11] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[11]),
        .Q(spi_tdr[11]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[12] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[12]),
        .Q(spi_tdr[12]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[13] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[13]),
        .Q(spi_tdr[13]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[14] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[14]),
        .Q(spi_tdr[14]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[15] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[15]),
        .Q(spi_tdr[15]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[16] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(s00_axi_wdata[16]),
        .Q(spi_tdr[16]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[17] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(s00_axi_wdata[17]),
        .Q(spi_tdr[17]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[18] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(s00_axi_wdata[18]),
        .Q(spi_tdr[18]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[19] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(s00_axi_wdata[19]),
        .Q(spi_tdr[19]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[1] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[1]),
        .Q(Q[1]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[20] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(s00_axi_wdata[20]),
        .Q(spi_tdr[20]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[21] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(s00_axi_wdata[21]),
        .Q(spi_tdr[21]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[22] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(s00_axi_wdata[22]),
        .Q(spi_tdr[22]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[23] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(s00_axi_wdata[23]),
        .Q(spi_tdr[23]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[24] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(s00_axi_wdata[24]),
        .Q(spi_tdr[24]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[25] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(s00_axi_wdata[25]),
        .Q(spi_tdr[25]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[26] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(s00_axi_wdata[26]),
        .Q(spi_tdr[26]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[27] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(s00_axi_wdata[27]),
        .Q(spi_tdr[27]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[28] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(s00_axi_wdata[28]),
        .Q(spi_tdr[28]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[29] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(s00_axi_wdata[29]),
        .Q(spi_tdr[29]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[2]),
        .Q(Q[2]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[30] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(s00_axi_wdata[30]),
        .Q(spi_tdr[30]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[31] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(s00_axi_wdata[31]),
        .Q(spi_tdr[31]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[3]),
        .Q(Q[3]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[4]),
        .Q(Q[4]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[5] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[5]),
        .Q(Q[5]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[6] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[6]),
        .Q(Q[6]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[7] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[7]),
        .Q(Q[7]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[8] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[8]),
        .Q(spi_tdr[8]),
        .R(s00_axi_aresetn_0));
  FDRE \spi_tdr_reg[9] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[9]),
        .Q(spi_tdr[9]),
        .R(s00_axi_aresetn_0));
endmodule

(* ORIG_REF_NAME = "spi_master" *) 
module design_1_axi_spi_fnd_ip_0_0_spi_master
   (E,
    busy_r,
    sclk,
    mosi,
    ss_n,
    \rx_data_r_reg[7]_0 ,
    s00_axi_aclk,
    sclk_r_reg_0,
    w_start,
    s00_axi_aresetn,
    Q,
    miso,
    \clk_div_r_reg[7]_0 );
  output [0:0]E;
  output busy_r;
  output sclk;
  output mosi;
  output ss_n;
  output [7:0]\rx_data_r_reg[7]_0 ;
  input s00_axi_aclk;
  input sclk_r_reg_0;
  input w_start;
  input s00_axi_aresetn;
  input [7:0]Q;
  input miso;
  input [7:0]\clk_div_r_reg[7]_0 ;

  wire [0:0]E;
  wire \FSM_sequential_state[0]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_1_n_0 ;
  wire [7:0]Q;
  wire \bit_cnt[0]_i_1_n_0 ;
  wire \bit_cnt[1]_i_1_n_0 ;
  wire \bit_cnt[2]_i_1_n_0 ;
  wire \bit_cnt[2]_i_2_n_0 ;
  wire \bit_cnt[2]_i_3_n_0 ;
  wire \bit_cnt_reg_n_0_[0] ;
  wire \bit_cnt_reg_n_0_[1] ;
  wire \bit_cnt_reg_n_0_[2] ;
  wire busy_r;
  wire busy_r_i_1_n_0;
  wire [7:0]clk_div_r;
  wire clk_div_r_1;
  wire [7:0]\clk_div_r_reg[7]_0 ;
  wire done_r;
  wire done_r_i_1_n_0;
  wire half_tick;
  wire [7:0]half_tick_cnt;
  wire \half_tick_cnt[3]_i_2_n_0 ;
  wire \half_tick_cnt[4]_i_2_n_0 ;
  wire \half_tick_cnt[5]_i_2_n_0 ;
  wire \half_tick_cnt[7]_i_2_n_0 ;
  wire \half_tick_cnt[7]_i_3_n_0 ;
  wire \half_tick_cnt[7]_i_4_n_0 ;
  wire \half_tick_cnt[7]_i_5_n_0 ;
  wire \half_tick_cnt_reg_n_0_[0] ;
  wire \half_tick_cnt_reg_n_0_[1] ;
  wire \half_tick_cnt_reg_n_0_[2] ;
  wire \half_tick_cnt_reg_n_0_[3] ;
  wire \half_tick_cnt_reg_n_0_[4] ;
  wire \half_tick_cnt_reg_n_0_[5] ;
  wire \half_tick_cnt_reg_n_0_[6] ;
  wire \half_tick_cnt_reg_n_0_[7] ;
  wire half_tick_reg_n_0;
  wire [7:1]in12;
  wire miso;
  wire mosi;
  wire mosi_r_i_1_n_0;
  wire mosi_r_i_2_n_0;
  wire p_0_in;
  wire \rx_data_r[7]_i_1_n_0 ;
  wire [7:0]\rx_data_r_reg[7]_0 ;
  wire [7:0]rx_shift_reg;
  wire rx_shift_reg_0;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire sclk;
  wire sclk_r_i_1_n_0;
  wire sclk_r_reg_0;
  wire ss_n;
  wire ss_r_i_1_n_0;
  wire [0:0]state__0;
  wire state__1;
  wire step_i_1_n_0;
  wire step_reg_n_0;
  wire [7:0]tx_shift_reg;
  wire \tx_shift_reg[7]_i_1_n_0 ;
  wire w_start;

  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h22300030)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(half_tick_reg_n_0),
        .I1(state__0),
        .I2(w_start),
        .I3(done_r),
        .I4(state__1),
        .O(\FSM_sequential_state[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h2C3C)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(half_tick_reg_n_0),
        .I1(state__0),
        .I2(done_r),
        .I3(state__1),
        .O(\FSM_sequential_state[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \FSM_sequential_state[1]_i_2 
       (.I0(half_tick_reg_n_0),
        .I1(\bit_cnt_reg_n_0_[1] ),
        .I2(\bit_cnt_reg_n_0_[0] ),
        .I3(\bit_cnt_reg_n_0_[2] ),
        .I4(step_reg_n_0),
        .O(state__1));
  (* FSM_ENCODED_STATES = "START:01,DATA:10,IDLE:00,STOP:11" *) 
  FDCE \FSM_sequential_state_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sclk_r_reg_0),
        .D(\FSM_sequential_state[0]_i_1_n_0 ),
        .Q(state__0));
  (* FSM_ENCODED_STATES = "START:01,DATA:10,IDLE:00,STOP:11" *) 
  FDCE \FSM_sequential_state_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sclk_r_reg_0),
        .D(\FSM_sequential_state[1]_i_1_n_0 ),
        .Q(done_r));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'h38)) 
    \bit_cnt[0]_i_1 
       (.I0(done_r),
        .I1(\bit_cnt[2]_i_2_n_0 ),
        .I2(\bit_cnt_reg_n_0_[0] ),
        .O(\bit_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h2F80)) 
    \bit_cnt[1]_i_1 
       (.I0(done_r),
        .I1(\bit_cnt_reg_n_0_[0] ),
        .I2(\bit_cnt[2]_i_2_n_0 ),
        .I3(\bit_cnt_reg_n_0_[1] ),
        .O(\bit_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h2AFF8000)) 
    \bit_cnt[2]_i_1 
       (.I0(done_r),
        .I1(\bit_cnt_reg_n_0_[1] ),
        .I2(\bit_cnt_reg_n_0_[0] ),
        .I3(\bit_cnt[2]_i_2_n_0 ),
        .I4(\bit_cnt_reg_n_0_[2] ),
        .O(\bit_cnt[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000022E22222)) 
    \bit_cnt[2]_i_2 
       (.I0(w_start),
        .I1(done_r),
        .I2(step_reg_n_0),
        .I3(\bit_cnt[2]_i_3_n_0 ),
        .I4(half_tick_reg_n_0),
        .I5(state__0),
        .O(\bit_cnt[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \bit_cnt[2]_i_3 
       (.I0(\bit_cnt_reg_n_0_[1] ),
        .I1(\bit_cnt_reg_n_0_[0] ),
        .I2(\bit_cnt_reg_n_0_[2] ),
        .O(\bit_cnt[2]_i_3_n_0 ));
  FDCE \bit_cnt_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sclk_r_reg_0),
        .D(\bit_cnt[0]_i_1_n_0 ),
        .Q(\bit_cnt_reg_n_0_[0] ));
  FDCE \bit_cnt_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sclk_r_reg_0),
        .D(\bit_cnt[1]_i_1_n_0 ),
        .Q(\bit_cnt_reg_n_0_[1] ));
  FDCE \bit_cnt_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sclk_r_reg_0),
        .D(\bit_cnt[2]_i_1_n_0 ),
        .Q(\bit_cnt_reg_n_0_[2] ));
  LUT4 #(
    .INIT(16'h3E02)) 
    busy_r_i_1
       (.I0(w_start),
        .I1(done_r),
        .I2(state__0),
        .I3(busy_r),
        .O(busy_r_i_1_n_0));
  FDCE busy_r_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sclk_r_reg_0),
        .D(busy_r_i_1_n_0),
        .Q(busy_r));
  LUT3 #(
    .INIT(8'h02)) 
    \clk_div_r[7]_i_1 
       (.I0(w_start),
        .I1(state__0),
        .I2(done_r),
        .O(clk_div_r_1));
  FDCE \clk_div_r_reg[0] 
       (.C(s00_axi_aclk),
        .CE(clk_div_r_1),
        .CLR(sclk_r_reg_0),
        .D(\clk_div_r_reg[7]_0 [0]),
        .Q(clk_div_r[0]));
  FDCE \clk_div_r_reg[1] 
       (.C(s00_axi_aclk),
        .CE(clk_div_r_1),
        .CLR(sclk_r_reg_0),
        .D(\clk_div_r_reg[7]_0 [1]),
        .Q(clk_div_r[1]));
  FDCE \clk_div_r_reg[2] 
       (.C(s00_axi_aclk),
        .CE(clk_div_r_1),
        .CLR(sclk_r_reg_0),
        .D(\clk_div_r_reg[7]_0 [2]),
        .Q(clk_div_r[2]));
  FDCE \clk_div_r_reg[3] 
       (.C(s00_axi_aclk),
        .CE(clk_div_r_1),
        .CLR(sclk_r_reg_0),
        .D(\clk_div_r_reg[7]_0 [3]),
        .Q(clk_div_r[3]));
  FDCE \clk_div_r_reg[4] 
       (.C(s00_axi_aclk),
        .CE(clk_div_r_1),
        .CLR(sclk_r_reg_0),
        .D(\clk_div_r_reg[7]_0 [4]),
        .Q(clk_div_r[4]));
  FDCE \clk_div_r_reg[5] 
       (.C(s00_axi_aclk),
        .CE(clk_div_r_1),
        .CLR(sclk_r_reg_0),
        .D(\clk_div_r_reg[7]_0 [5]),
        .Q(clk_div_r[5]));
  FDCE \clk_div_r_reg[6] 
       (.C(s00_axi_aclk),
        .CE(clk_div_r_1),
        .CLR(sclk_r_reg_0),
        .D(\clk_div_r_reg[7]_0 [6]),
        .Q(clk_div_r[6]));
  FDCE \clk_div_r_reg[7] 
       (.C(s00_axi_aclk),
        .CE(clk_div_r_1),
        .CLR(sclk_r_reg_0),
        .D(\clk_div_r_reg[7]_0 [7]),
        .Q(clk_div_r[7]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    done_r_i_1
       (.I0(done_r),
        .I1(state__0),
        .I2(E),
        .O(done_r_i_1_n_0));
  FDCE done_r_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sclk_r_reg_0),
        .D(done_r_i_1_n_0),
        .Q(E));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h0100)) 
    \half_tick_cnt[0]_i_1 
       (.I0(state__0),
        .I1(\half_tick_cnt_reg_n_0_[0] ),
        .I2(\half_tick_cnt[7]_i_3_n_0 ),
        .I3(done_r),
        .O(half_tick_cnt[0]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00140000)) 
    \half_tick_cnt[1]_i_1 
       (.I0(state__0),
        .I1(\half_tick_cnt_reg_n_0_[1] ),
        .I2(\half_tick_cnt_reg_n_0_[0] ),
        .I3(\half_tick_cnt[7]_i_3_n_0 ),
        .I4(done_r),
        .O(half_tick_cnt[1]));
  LUT6 #(
    .INIT(64'h0000144400000000)) 
    \half_tick_cnt[2]_i_1 
       (.I0(state__0),
        .I1(\half_tick_cnt_reg_n_0_[2] ),
        .I2(\half_tick_cnt_reg_n_0_[1] ),
        .I3(\half_tick_cnt_reg_n_0_[0] ),
        .I4(\half_tick_cnt[7]_i_3_n_0 ),
        .I5(done_r),
        .O(half_tick_cnt[2]));
  LUT5 #(
    .INIT(32'h00140000)) 
    \half_tick_cnt[3]_i_1 
       (.I0(state__0),
        .I1(\half_tick_cnt_reg_n_0_[3] ),
        .I2(\half_tick_cnt[3]_i_2_n_0 ),
        .I3(\half_tick_cnt[7]_i_3_n_0 ),
        .I4(done_r),
        .O(half_tick_cnt[3]));
  LUT3 #(
    .INIT(8'h80)) 
    \half_tick_cnt[3]_i_2 
       (.I0(\half_tick_cnt_reg_n_0_[2] ),
        .I1(\half_tick_cnt_reg_n_0_[0] ),
        .I2(\half_tick_cnt_reg_n_0_[1] ),
        .O(\half_tick_cnt[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00140000)) 
    \half_tick_cnt[4]_i_1 
       (.I0(state__0),
        .I1(\half_tick_cnt_reg_n_0_[4] ),
        .I2(\half_tick_cnt[4]_i_2_n_0 ),
        .I3(\half_tick_cnt[7]_i_3_n_0 ),
        .I4(done_r),
        .O(half_tick_cnt[4]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \half_tick_cnt[4]_i_2 
       (.I0(\half_tick_cnt_reg_n_0_[3] ),
        .I1(\half_tick_cnt_reg_n_0_[1] ),
        .I2(\half_tick_cnt_reg_n_0_[0] ),
        .I3(\half_tick_cnt_reg_n_0_[2] ),
        .O(\half_tick_cnt[4]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00140000)) 
    \half_tick_cnt[5]_i_1 
       (.I0(state__0),
        .I1(\half_tick_cnt_reg_n_0_[5] ),
        .I2(\half_tick_cnt[5]_i_2_n_0 ),
        .I3(\half_tick_cnt[7]_i_3_n_0 ),
        .I4(done_r),
        .O(half_tick_cnt[5]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \half_tick_cnt[5]_i_2 
       (.I0(\half_tick_cnt_reg_n_0_[4] ),
        .I1(\half_tick_cnt_reg_n_0_[2] ),
        .I2(\half_tick_cnt_reg_n_0_[0] ),
        .I3(\half_tick_cnt_reg_n_0_[1] ),
        .I4(\half_tick_cnt_reg_n_0_[3] ),
        .O(\half_tick_cnt[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h00140000)) 
    \half_tick_cnt[6]_i_1 
       (.I0(state__0),
        .I1(\half_tick_cnt_reg_n_0_[6] ),
        .I2(\half_tick_cnt[7]_i_2_n_0 ),
        .I3(\half_tick_cnt[7]_i_3_n_0 ),
        .I4(done_r),
        .O(half_tick_cnt[6]));
  LUT6 #(
    .INIT(64'h0000144400000000)) 
    \half_tick_cnt[7]_i_1 
       (.I0(state__0),
        .I1(\half_tick_cnt_reg_n_0_[7] ),
        .I2(\half_tick_cnt_reg_n_0_[6] ),
        .I3(\half_tick_cnt[7]_i_2_n_0 ),
        .I4(\half_tick_cnt[7]_i_3_n_0 ),
        .I5(done_r),
        .O(half_tick_cnt[7]));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \half_tick_cnt[7]_i_2 
       (.I0(\half_tick_cnt_reg_n_0_[5] ),
        .I1(\half_tick_cnt_reg_n_0_[3] ),
        .I2(\half_tick_cnt_reg_n_0_[1] ),
        .I3(\half_tick_cnt_reg_n_0_[0] ),
        .I4(\half_tick_cnt_reg_n_0_[2] ),
        .I5(\half_tick_cnt_reg_n_0_[4] ),
        .O(\half_tick_cnt[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h9009000000000000)) 
    \half_tick_cnt[7]_i_3 
       (.I0(clk_div_r[7]),
        .I1(\half_tick_cnt_reg_n_0_[7] ),
        .I2(clk_div_r[6]),
        .I3(\half_tick_cnt_reg_n_0_[6] ),
        .I4(\half_tick_cnt[7]_i_4_n_0 ),
        .I5(\half_tick_cnt[7]_i_5_n_0 ),
        .O(\half_tick_cnt[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \half_tick_cnt[7]_i_4 
       (.I0(\half_tick_cnt_reg_n_0_[3] ),
        .I1(clk_div_r[3]),
        .I2(clk_div_r[5]),
        .I3(\half_tick_cnt_reg_n_0_[5] ),
        .I4(clk_div_r[4]),
        .I5(\half_tick_cnt_reg_n_0_[4] ),
        .O(\half_tick_cnt[7]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \half_tick_cnt[7]_i_5 
       (.I0(\half_tick_cnt_reg_n_0_[0] ),
        .I1(clk_div_r[0]),
        .I2(clk_div_r[2]),
        .I3(\half_tick_cnt_reg_n_0_[2] ),
        .I4(clk_div_r[1]),
        .I5(\half_tick_cnt_reg_n_0_[1] ),
        .O(\half_tick_cnt[7]_i_5_n_0 ));
  FDCE \half_tick_cnt_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sclk_r_reg_0),
        .D(half_tick_cnt[0]),
        .Q(\half_tick_cnt_reg_n_0_[0] ));
  FDCE \half_tick_cnt_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sclk_r_reg_0),
        .D(half_tick_cnt[1]),
        .Q(\half_tick_cnt_reg_n_0_[1] ));
  FDCE \half_tick_cnt_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sclk_r_reg_0),
        .D(half_tick_cnt[2]),
        .Q(\half_tick_cnt_reg_n_0_[2] ));
  FDCE \half_tick_cnt_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sclk_r_reg_0),
        .D(half_tick_cnt[3]),
        .Q(\half_tick_cnt_reg_n_0_[3] ));
  FDCE \half_tick_cnt_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sclk_r_reg_0),
        .D(half_tick_cnt[4]),
        .Q(\half_tick_cnt_reg_n_0_[4] ));
  FDCE \half_tick_cnt_reg[5] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sclk_r_reg_0),
        .D(half_tick_cnt[5]),
        .Q(\half_tick_cnt_reg_n_0_[5] ));
  FDCE \half_tick_cnt_reg[6] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sclk_r_reg_0),
        .D(half_tick_cnt[6]),
        .Q(\half_tick_cnt_reg_n_0_[6] ));
  FDCE \half_tick_cnt_reg[7] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sclk_r_reg_0),
        .D(half_tick_cnt[7]),
        .Q(\half_tick_cnt_reg_n_0_[7] ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h40)) 
    half_tick_i_1
       (.I0(state__0),
        .I1(\half_tick_cnt[7]_i_3_n_0 ),
        .I2(done_r),
        .O(half_tick));
  FDCE half_tick_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sclk_r_reg_0),
        .D(half_tick),
        .Q(half_tick_reg_n_0));
  LUT5 #(
    .INIT(32'hEBEFEBE3)) 
    mosi_r_i_1
       (.I0(p_0_in),
        .I1(done_r),
        .I2(state__0),
        .I3(mosi_r_i_2_n_0),
        .I4(mosi),
        .O(mosi_r_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h2AAA0000)) 
    mosi_r_i_2
       (.I0(half_tick_reg_n_0),
        .I1(\bit_cnt_reg_n_0_[2] ),
        .I2(\bit_cnt_reg_n_0_[1] ),
        .I3(\bit_cnt_reg_n_0_[0] ),
        .I4(step_reg_n_0),
        .O(mosi_r_i_2_n_0));
  FDPE mosi_r_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(mosi_r_i_1_n_0),
        .PRE(sclk_r_reg_0),
        .Q(mosi));
  LUT4 #(
    .INIT(16'h0080)) 
    \rx_data_r[7]_i_1 
       (.I0(s00_axi_aresetn),
        .I1(done_r),
        .I2(state__1),
        .I3(state__0),
        .O(\rx_data_r[7]_i_1_n_0 ));
  FDRE \rx_data_r_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r[7]_i_1_n_0 ),
        .D(rx_shift_reg[0]),
        .Q(\rx_data_r_reg[7]_0 [0]),
        .R(1'b0));
  FDRE \rx_data_r_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r[7]_i_1_n_0 ),
        .D(rx_shift_reg[1]),
        .Q(\rx_data_r_reg[7]_0 [1]),
        .R(1'b0));
  FDRE \rx_data_r_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r[7]_i_1_n_0 ),
        .D(rx_shift_reg[2]),
        .Q(\rx_data_r_reg[7]_0 [2]),
        .R(1'b0));
  FDRE \rx_data_r_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r[7]_i_1_n_0 ),
        .D(rx_shift_reg[3]),
        .Q(\rx_data_r_reg[7]_0 [3]),
        .R(1'b0));
  FDRE \rx_data_r_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r[7]_i_1_n_0 ),
        .D(rx_shift_reg[4]),
        .Q(\rx_data_r_reg[7]_0 [4]),
        .R(1'b0));
  FDRE \rx_data_r_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r[7]_i_1_n_0 ),
        .D(rx_shift_reg[5]),
        .Q(\rx_data_r_reg[7]_0 [5]),
        .R(1'b0));
  FDRE \rx_data_r_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r[7]_i_1_n_0 ),
        .D(rx_shift_reg[6]),
        .Q(\rx_data_r_reg[7]_0 [6]),
        .R(1'b0));
  FDRE \rx_data_r_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r[7]_i_1_n_0 ),
        .D(rx_shift_reg[7]),
        .Q(\rx_data_r_reg[7]_0 [7]),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h0400)) 
    \rx_shift_reg[7]_i_1 
       (.I0(state__0),
        .I1(half_tick_reg_n_0),
        .I2(step_reg_n_0),
        .I3(done_r),
        .O(rx_shift_reg_0));
  FDCE \rx_shift_reg_reg[0] 
       (.C(s00_axi_aclk),
        .CE(rx_shift_reg_0),
        .CLR(sclk_r_reg_0),
        .D(miso),
        .Q(rx_shift_reg[0]));
  FDCE \rx_shift_reg_reg[1] 
       (.C(s00_axi_aclk),
        .CE(rx_shift_reg_0),
        .CLR(sclk_r_reg_0),
        .D(rx_shift_reg[0]),
        .Q(rx_shift_reg[1]));
  FDCE \rx_shift_reg_reg[2] 
       (.C(s00_axi_aclk),
        .CE(rx_shift_reg_0),
        .CLR(sclk_r_reg_0),
        .D(rx_shift_reg[1]),
        .Q(rx_shift_reg[2]));
  FDCE \rx_shift_reg_reg[3] 
       (.C(s00_axi_aclk),
        .CE(rx_shift_reg_0),
        .CLR(sclk_r_reg_0),
        .D(rx_shift_reg[2]),
        .Q(rx_shift_reg[3]));
  FDCE \rx_shift_reg_reg[4] 
       (.C(s00_axi_aclk),
        .CE(rx_shift_reg_0),
        .CLR(sclk_r_reg_0),
        .D(rx_shift_reg[3]),
        .Q(rx_shift_reg[4]));
  FDCE \rx_shift_reg_reg[5] 
       (.C(s00_axi_aclk),
        .CE(rx_shift_reg_0),
        .CLR(sclk_r_reg_0),
        .D(rx_shift_reg[4]),
        .Q(rx_shift_reg[5]));
  FDCE \rx_shift_reg_reg[6] 
       (.C(s00_axi_aclk),
        .CE(rx_shift_reg_0),
        .CLR(sclk_r_reg_0),
        .D(rx_shift_reg[5]),
        .Q(rx_shift_reg[6]));
  FDCE \rx_shift_reg_reg[7] 
       (.C(s00_axi_aclk),
        .CE(rx_shift_reg_0),
        .CLR(sclk_r_reg_0),
        .D(rx_shift_reg[6]),
        .Q(rx_shift_reg[7]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h3408)) 
    sclk_r_i_1
       (.I0(half_tick_reg_n_0),
        .I1(done_r),
        .I2(state__0),
        .I3(sclk),
        .O(sclk_r_i_1_n_0));
  FDCE sclk_r_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sclk_r_reg_0),
        .D(sclk_r_i_1_n_0),
        .Q(sclk));
  LUT4 #(
    .INIT(16'hFDC1)) 
    ss_r_i_1
       (.I0(w_start),
        .I1(done_r),
        .I2(state__0),
        .I3(ss_n),
        .O(ss_r_i_1_n_0));
  FDPE ss_r_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(ss_r_i_1_n_0),
        .PRE(sclk_r_reg_0),
        .Q(ss_n));
  LUT5 #(
    .INIT(32'hFF1D00C0)) 
    step_i_1
       (.I0(w_start),
        .I1(done_r),
        .I2(half_tick_reg_n_0),
        .I3(state__0),
        .I4(step_reg_n_0),
        .O(step_i_1_n_0));
  FDCE step_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(sclk_r_reg_0),
        .D(step_i_1_n_0),
        .Q(step_reg_n_0));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \tx_shift_reg[0]_i_1 
       (.I0(state__0),
        .I1(Q[0]),
        .I2(done_r),
        .O(tx_shift_reg[0]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hAAB8)) 
    \tx_shift_reg[1]_i_1 
       (.I0(in12[1]),
        .I1(state__0),
        .I2(Q[1]),
        .I3(done_r),
        .O(tx_shift_reg[1]));
  LUT4 #(
    .INIT(16'hAAB8)) 
    \tx_shift_reg[2]_i_1 
       (.I0(in12[2]),
        .I1(state__0),
        .I2(Q[2]),
        .I3(done_r),
        .O(tx_shift_reg[2]));
  LUT4 #(
    .INIT(16'hAAB8)) 
    \tx_shift_reg[3]_i_1 
       (.I0(in12[3]),
        .I1(state__0),
        .I2(Q[3]),
        .I3(done_r),
        .O(tx_shift_reg[3]));
  LUT4 #(
    .INIT(16'hAAB8)) 
    \tx_shift_reg[4]_i_1 
       (.I0(in12[4]),
        .I1(state__0),
        .I2(Q[4]),
        .I3(done_r),
        .O(tx_shift_reg[4]));
  LUT4 #(
    .INIT(16'hAAB8)) 
    \tx_shift_reg[5]_i_1 
       (.I0(in12[5]),
        .I1(state__0),
        .I2(Q[5]),
        .I3(done_r),
        .O(tx_shift_reg[5]));
  LUT4 #(
    .INIT(16'hAAB8)) 
    \tx_shift_reg[6]_i_1 
       (.I0(in12[6]),
        .I1(state__0),
        .I2(Q[6]),
        .I3(done_r),
        .O(tx_shift_reg[6]));
  LUT4 #(
    .INIT(16'h3B38)) 
    \tx_shift_reg[7]_i_1 
       (.I0(mosi_r_i_2_n_0),
        .I1(done_r),
        .I2(state__0),
        .I3(w_start),
        .O(\tx_shift_reg[7]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAAB8)) 
    \tx_shift_reg[7]_i_2 
       (.I0(in12[7]),
        .I1(state__0),
        .I2(Q[7]),
        .I3(done_r),
        .O(tx_shift_reg[7]));
  FDCE \tx_shift_reg_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\tx_shift_reg[7]_i_1_n_0 ),
        .CLR(sclk_r_reg_0),
        .D(tx_shift_reg[0]),
        .Q(in12[1]));
  FDCE \tx_shift_reg_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\tx_shift_reg[7]_i_1_n_0 ),
        .CLR(sclk_r_reg_0),
        .D(tx_shift_reg[1]),
        .Q(in12[2]));
  FDCE \tx_shift_reg_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\tx_shift_reg[7]_i_1_n_0 ),
        .CLR(sclk_r_reg_0),
        .D(tx_shift_reg[2]),
        .Q(in12[3]));
  FDCE \tx_shift_reg_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\tx_shift_reg[7]_i_1_n_0 ),
        .CLR(sclk_r_reg_0),
        .D(tx_shift_reg[3]),
        .Q(in12[4]));
  FDCE \tx_shift_reg_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\tx_shift_reg[7]_i_1_n_0 ),
        .CLR(sclk_r_reg_0),
        .D(tx_shift_reg[4]),
        .Q(in12[5]));
  FDCE \tx_shift_reg_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\tx_shift_reg[7]_i_1_n_0 ),
        .CLR(sclk_r_reg_0),
        .D(tx_shift_reg[5]),
        .Q(in12[6]));
  FDCE \tx_shift_reg_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\tx_shift_reg[7]_i_1_n_0 ),
        .CLR(sclk_r_reg_0),
        .D(tx_shift_reg[6]),
        .Q(in12[7]));
  FDCE \tx_shift_reg_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\tx_shift_reg[7]_i_1_n_0 ),
        .CLR(sclk_r_reg_0),
        .D(tx_shift_reg[7]),
        .Q(p_0_in));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
