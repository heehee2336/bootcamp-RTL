// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Tue Nov 24 15:01:31 2026
// Host        : DESKTOP-7CFQ9ND running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_uart_1_0_sim_netlist.v
// Design      : design_1_uart_1_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_uart_1_0,uart_v1_0,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* X_CORE_INFO = "uart_v1_0,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (rx,
    tx,
    intr,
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
  input rx;
  output tx;
  (* X_INTERFACE_INFO = "xilinx.com:signal:interrupt:1.0 intr INTERRUPT" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME intr, SENSITIVITY LEVEL_HIGH, PortWidth 1" *) output intr;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 S00_AXI_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI_CLK, ASSOCIATED_BUSIF S00_AXI, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_clk_wiz_1_0_clk_out1, INSERT_VIP 0" *) input s00_axi_aclk;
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
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S00_AXI RREADY" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 4, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 4, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_clk_wiz_1_0_clk_out1, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input s00_axi_rready;

  wire \<const0> ;
  wire intr;
  wire rx;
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
  wire s00_axi_wvalid;
  wire tx;

  assign s00_axi_bresp[1] = \<const0> ;
  assign s00_axi_bresp[0] = \<const0> ;
  assign s00_axi_rresp[1] = \<const0> ;
  assign s00_axi_rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_v1_0 inst
       (.axi_rvalid_reg(s00_axi_rvalid),
        .intr(intr),
        .rx(rx),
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
        .s00_axi_wdata(s00_axi_wdata),
        .s00_axi_wready(s00_axi_wready),
        .s00_axi_wvalid(s00_axi_wvalid),
        .tx(tx));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart
   (tx_busy_r,
    tx,
    rx_done,
    D,
    tx_start,
    s00_axi_aclk,
    SR,
    rx,
    \tx_data_r_reg[7] );
  output tx_busy_r;
  output tx;
  output rx_done;
  output [7:0]D;
  input tx_start;
  input s00_axi_aclk;
  input [0:0]SR;
  input rx;
  input [7:0]\tx_data_r_reg[7] ;

  wire [7:0]D;
  wire [0:0]SR;
  wire rx;
  wire rx_done;
  wire s00_axi_aclk;
  wire tx;
  wire tx_busy_r;
  wire [7:0]\tx_data_r_reg[7] ;
  wire tx_start;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_rx UART_RX
       (.D(D),
        .SR(SR),
        .rx(rx),
        .rx_done(rx_done),
        .s00_axi_aclk(s00_axi_aclk));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_tx UART_TX
       (.SR(SR),
        .s00_axi_aclk(s00_axi_aclk),
        .tx(tx),
        .tx_busy_r(tx_busy_r),
        .\tx_data_r_reg[7]_0 (\tx_data_r_reg[7] ),
        .tx_start(tx_start));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_rx
   (rx_done,
    D,
    rx,
    s00_axi_aclk,
    SR);
  output rx_done;
  output [7:0]D;
  input rx;
  input s00_axi_aclk;
  input [0:0]SR;

  wire [7:0]D;
  wire \FSM_sequential_state[0]_i_1__0_n_0 ;
  wire \FSM_sequential_state[0]_i_2__0_n_0 ;
  wire \FSM_sequential_state[0]_i_3_n_0 ;
  wire \FSM_sequential_state[0]_i_4_n_0 ;
  wire \FSM_sequential_state[1]_i_1__0_n_0 ;
  wire \FSM_sequential_state[1]_i_2__0_n_0 ;
  wire \FSM_sequential_state[1]_i_3_n_0 ;
  wire \FSM_sequential_state[1]_i_4_n_0 ;
  wire \FSM_sequential_state[1]_i_5_n_0 ;
  wire \FSM_sequential_state[1]_i_6_n_0 ;
  wire \FSM_sequential_state[1]_i_7_n_0 ;
  wire [0:0]SR;
  wire bit_idx;
  wire \bit_idx[0]_i_1_n_0 ;
  wire \bit_idx[1]_i_1_n_0 ;
  wire \bit_idx[2]_i_1_n_0 ;
  wire \bit_idx_reg_n_0_[0] ;
  wire \bit_idx_reg_n_0_[1] ;
  wire \bit_idx_reg_n_0_[2] ;
  wire clk_cnt;
  wire \clk_cnt[0]_i_1__0_n_0 ;
  wire \clk_cnt[0]_i_2_n_0 ;
  wire \clk_cnt[10]_i_10_n_0 ;
  wire \clk_cnt[10]_i_11_n_0 ;
  wire \clk_cnt[10]_i_2__0_n_0 ;
  wire \clk_cnt[10]_i_3__0_n_0 ;
  wire \clk_cnt[10]_i_4__0_n_0 ;
  wire \clk_cnt[10]_i_5_n_0 ;
  wire \clk_cnt[10]_i_6_n_0 ;
  wire \clk_cnt[10]_i_7_n_0 ;
  wire \clk_cnt[10]_i_8_n_0 ;
  wire \clk_cnt[10]_i_9_n_0 ;
  wire \clk_cnt[1]_i_1__0_n_0 ;
  wire \clk_cnt[2]_i_1__0_n_0 ;
  wire \clk_cnt[3]_i_1__0_n_0 ;
  wire \clk_cnt[4]_i_1__0_n_0 ;
  wire \clk_cnt[4]_i_2_n_0 ;
  wire \clk_cnt[5]_i_1__0_n_0 ;
  wire \clk_cnt[6]_i_1__0_n_0 ;
  wire \clk_cnt[7]_i_1__0_n_0 ;
  wire \clk_cnt[7]_i_2__0_n_0 ;
  wire \clk_cnt[8]_i_1__0_n_0 ;
  wire \clk_cnt[8]_i_2__0_n_0 ;
  wire \clk_cnt[9]_i_1__0_n_0 ;
  wire \clk_cnt[9]_i_2__0_n_0 ;
  wire \clk_cnt_reg_n_0_[0] ;
  wire \clk_cnt_reg_n_0_[10] ;
  wire \clk_cnt_reg_n_0_[1] ;
  wire \clk_cnt_reg_n_0_[2] ;
  wire \clk_cnt_reg_n_0_[3] ;
  wire \clk_cnt_reg_n_0_[4] ;
  wire \clk_cnt_reg_n_0_[5] ;
  wire \clk_cnt_reg_n_0_[6] ;
  wire \clk_cnt_reg_n_0_[7] ;
  wire \clk_cnt_reg_n_0_[8] ;
  wire \clk_cnt_reg_n_0_[9] ;
  wire rx;
  wire \rx_data_r[0]_i_1_n_0 ;
  wire \rx_data_r[1]_i_1_n_0 ;
  wire \rx_data_r[2]_i_1_n_0 ;
  wire \rx_data_r[3]_i_1_n_0 ;
  wire \rx_data_r[4]_i_1_n_0 ;
  wire \rx_data_r[5]_i_1_n_0 ;
  wire \rx_data_r[6]_i_1_n_0 ;
  wire \rx_data_r[7]_i_1_n_0 ;
  wire \rx_data_r[7]_i_2_n_0 ;
  wire \rx_data_r[7]_i_3_n_0 ;
  wire rx_done;
  wire rx_done_r_i_1_n_0;
  wire rx_sync;
  wire rx_sync0;
  wire s00_axi_aclk;
  wire [1:0]state__0;

  LUT6 #(
    .INIT(64'h01000101FCFFFCFC)) 
    \FSM_sequential_state[0]_i_1__0 
       (.I0(\FSM_sequential_state[1]_i_4_n_0 ),
        .I1(\FSM_sequential_state[1]_i_3_n_0 ),
        .I2(\FSM_sequential_state[0]_i_2__0_n_0 ),
        .I3(\FSM_sequential_state[0]_i_3_n_0 ),
        .I4(\FSM_sequential_state[0]_i_4_n_0 ),
        .I5(state__0[0]),
        .O(\FSM_sequential_state[0]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \FSM_sequential_state[0]_i_2__0 
       (.I0(state__0[1]),
        .I1(state__0[0]),
        .I2(rx_sync),
        .O(\FSM_sequential_state[0]_i_2__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \FSM_sequential_state[0]_i_3 
       (.I0(\clk_cnt_reg_n_0_[9] ),
        .I1(\clk_cnt_reg_n_0_[6] ),
        .I2(\FSM_sequential_state[1]_i_5_n_0 ),
        .O(\FSM_sequential_state[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \FSM_sequential_state[0]_i_4 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .I2(\clk_cnt_reg_n_0_[0] ),
        .I3(\clk_cnt_reg_n_0_[1] ),
        .I4(\clk_cnt_reg_n_0_[7] ),
        .I5(\clk_cnt_reg_n_0_[4] ),
        .O(\FSM_sequential_state[0]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h33CC36CC)) 
    \FSM_sequential_state[1]_i_1__0 
       (.I0(\FSM_sequential_state[1]_i_2__0_n_0 ),
        .I1(state__0[1]),
        .I2(\FSM_sequential_state[1]_i_3_n_0 ),
        .I3(state__0[0]),
        .I4(\FSM_sequential_state[1]_i_4_n_0 ),
        .O(\FSM_sequential_state[1]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h0002)) 
    \FSM_sequential_state[1]_i_2__0 
       (.I0(\FSM_sequential_state[0]_i_4_n_0 ),
        .I1(\FSM_sequential_state[1]_i_5_n_0 ),
        .I2(\clk_cnt_reg_n_0_[6] ),
        .I3(\clk_cnt_reg_n_0_[9] ),
        .O(\FSM_sequential_state[1]_i_2__0_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000080000)) 
    \FSM_sequential_state[1]_i_3 
       (.I0(\clk_cnt[4]_i_2_n_0 ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(\FSM_sequential_state[1]_i_5_n_0 ),
        .I4(\FSM_sequential_state[1]_i_6_n_0 ),
        .I5(\FSM_sequential_state[1]_i_7_n_0 ),
        .O(\FSM_sequential_state[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000004)) 
    \FSM_sequential_state[1]_i_4 
       (.I0(\clk_cnt_reg_n_0_[0] ),
        .I1(state__0[1]),
        .I2(\clk_cnt[10]_i_3__0_n_0 ),
        .I3(\clk_cnt_reg_n_0_[9] ),
        .I4(\clk_cnt_reg_n_0_[6] ),
        .I5(\FSM_sequential_state[1]_i_5_n_0 ),
        .O(\FSM_sequential_state[1]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'hFFFFFFBF)) 
    \FSM_sequential_state[1]_i_5 
       (.I0(\clk_cnt_reg_n_0_[2] ),
        .I1(\clk_cnt_reg_n_0_[5] ),
        .I2(\clk_cnt_reg_n_0_[8] ),
        .I3(\clk_cnt_reg_n_0_[10] ),
        .I4(\clk_cnt_reg_n_0_[3] ),
        .O(\FSM_sequential_state[1]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \FSM_sequential_state[1]_i_6 
       (.I0(\clk_cnt_reg_n_0_[4] ),
        .I1(\clk_cnt_reg_n_0_[6] ),
        .I2(\clk_cnt_reg_n_0_[7] ),
        .I3(\clk_cnt_reg_n_0_[9] ),
        .O(\FSM_sequential_state[1]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h7F)) 
    \FSM_sequential_state[1]_i_7 
       (.I0(\bit_idx_reg_n_0_[1] ),
        .I1(\bit_idx_reg_n_0_[0] ),
        .I2(\bit_idx_reg_n_0_[2] ),
        .O(\FSM_sequential_state[1]_i_7_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:00,S_START:01,S_DATA:10,S_STOP:11" *) 
  FDCE \FSM_sequential_state_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(SR),
        .D(\FSM_sequential_state[0]_i_1__0_n_0 ),
        .Q(state__0[0]));
  (* FSM_ENCODED_STATES = "S_IDLE:00,S_START:01,S_DATA:10,S_STOP:11" *) 
  FDCE \FSM_sequential_state_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(SR),
        .D(\FSM_sequential_state[1]_i_1__0_n_0 ),
        .Q(state__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h4FE0)) 
    \bit_idx[0]_i_1 
       (.I0(state__0[1]),
        .I1(rx_sync),
        .I2(bit_idx),
        .I3(\bit_idx_reg_n_0_[0] ),
        .O(\bit_idx[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h74FFB800)) 
    \bit_idx[1]_i_1 
       (.I0(\bit_idx_reg_n_0_[0] ),
        .I1(state__0[1]),
        .I2(rx_sync),
        .I3(bit_idx),
        .I4(\bit_idx_reg_n_0_[1] ),
        .O(\bit_idx[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7F70FFFF8F800000)) 
    \bit_idx[2]_i_1 
       (.I0(\bit_idx_reg_n_0_[1] ),
        .I1(\bit_idx_reg_n_0_[0] ),
        .I2(state__0[1]),
        .I3(rx_sync),
        .I4(bit_idx),
        .I5(\bit_idx_reg_n_0_[2] ),
        .O(\bit_idx[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000500050C050005)) 
    \bit_idx[2]_i_2 
       (.I0(rx_sync),
        .I1(\FSM_sequential_state[1]_i_6_n_0 ),
        .I2(state__0[0]),
        .I3(state__0[1]),
        .I4(\clk_cnt[4]_i_2_n_0 ),
        .I5(\FSM_sequential_state[1]_i_5_n_0 ),
        .O(bit_idx));
  FDCE \bit_idx_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(SR),
        .D(\bit_idx[0]_i_1_n_0 ),
        .Q(\bit_idx_reg_n_0_[0] ));
  FDCE \bit_idx_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(SR),
        .D(\bit_idx[1]_i_1_n_0 ),
        .Q(\bit_idx_reg_n_0_[1] ));
  FDCE \bit_idx_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(SR),
        .D(\bit_idx[2]_i_1_n_0 ),
        .Q(\bit_idx_reg_n_0_[2] ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h04FE045E)) 
    \clk_cnt[0]_i_1__0 
       (.I0(state__0[0]),
        .I1(rx_sync),
        .I2(state__0[1]),
        .I3(\clk_cnt_reg_n_0_[0] ),
        .I4(\clk_cnt[0]_i_2_n_0 ),
        .O(\clk_cnt[0]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hFEFFFFFFFFFFFFFF)) 
    \clk_cnt[0]_i_2 
       (.I0(\FSM_sequential_state[1]_i_5_n_0 ),
        .I1(\clk_cnt_reg_n_0_[6] ),
        .I2(\clk_cnt_reg_n_0_[9] ),
        .I3(\clk_cnt_reg_n_0_[1] ),
        .I4(\clk_cnt_reg_n_0_[4] ),
        .I5(\clk_cnt_reg_n_0_[7] ),
        .O(\clk_cnt[0]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \clk_cnt[10]_i_10 
       (.I0(state__0[1]),
        .I1(\clk_cnt_reg_n_0_[1] ),
        .O(\clk_cnt[10]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \clk_cnt[10]_i_11 
       (.I0(state__0[0]),
        .I1(state__0[1]),
        .O(\clk_cnt[10]_i_11_n_0 ));
  LUT3 #(
    .INIT(8'hEF)) 
    \clk_cnt[10]_i_1__0 
       (.I0(state__0[1]),
        .I1(state__0[0]),
        .I2(rx_sync),
        .O(clk_cnt));
  LUT4 #(
    .INIT(16'hB400)) 
    \clk_cnt[10]_i_2__0 
       (.I0(\clk_cnt[10]_i_3__0_n_0 ),
        .I1(\clk_cnt[10]_i_4__0_n_0 ),
        .I2(\clk_cnt_reg_n_0_[10] ),
        .I3(\clk_cnt[10]_i_5_n_0 ),
        .O(\clk_cnt[10]_i_2__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    \clk_cnt[10]_i_3__0 
       (.I0(\clk_cnt_reg_n_0_[7] ),
        .I1(\clk_cnt_reg_n_0_[4] ),
        .I2(\clk_cnt_reg_n_0_[1] ),
        .O(\clk_cnt[10]_i_3__0_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \clk_cnt[10]_i_4__0 
       (.I0(\clk_cnt_reg_n_0_[5] ),
        .I1(\clk_cnt_reg_n_0_[8] ),
        .I2(\clk_cnt[10]_i_6_n_0 ),
        .I3(\clk_cnt_reg_n_0_[0] ),
        .I4(\clk_cnt_reg_n_0_[6] ),
        .I5(\clk_cnt_reg_n_0_[9] ),
        .O(\clk_cnt[10]_i_4__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFEFFFEFFFE)) 
    \clk_cnt[10]_i_5 
       (.I0(\clk_cnt[10]_i_7_n_0 ),
        .I1(\clk_cnt[10]_i_8_n_0 ),
        .I2(\clk_cnt[10]_i_9_n_0 ),
        .I3(\clk_cnt[10]_i_10_n_0 ),
        .I4(\FSM_sequential_state[1]_i_5_n_0 ),
        .I5(\clk_cnt[10]_i_11_n_0 ),
        .O(\clk_cnt[10]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \clk_cnt[10]_i_6 
       (.I0(\clk_cnt_reg_n_0_[2] ),
        .I1(\clk_cnt_reg_n_0_[3] ),
        .O(\clk_cnt[10]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hFFE0F5E0E0E0E0E0)) 
    \clk_cnt[10]_i_7 
       (.I0(\clk_cnt_reg_n_0_[6] ),
        .I1(\clk_cnt_reg_n_0_[9] ),
        .I2(state__0[0]),
        .I3(state__0[1]),
        .I4(\clk_cnt_reg_n_0_[7] ),
        .I5(\clk_cnt_reg_n_0_[0] ),
        .O(\clk_cnt[10]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hA03CEC3C)) 
    \clk_cnt[10]_i_8 
       (.I0(\clk_cnt_reg_n_0_[1] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(\clk_cnt_reg_n_0_[0] ),
        .I4(\clk_cnt_reg_n_0_[9] ),
        .O(\clk_cnt[10]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h88F0F8F0)) 
    \clk_cnt[10]_i_9 
       (.I0(\clk_cnt_reg_n_0_[0] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(\clk_cnt_reg_n_0_[4] ),
        .I4(\clk_cnt_reg_n_0_[7] ),
        .O(\clk_cnt[10]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h606060606060FF60)) 
    \clk_cnt[1]_i_1__0 
       (.I0(\clk_cnt_reg_n_0_[0] ),
        .I1(\clk_cnt_reg_n_0_[1] ),
        .I2(\clk_cnt[10]_i_5_n_0 ),
        .I3(rx_sync),
        .I4(state__0[0]),
        .I5(state__0[1]),
        .O(\clk_cnt[1]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h7800)) 
    \clk_cnt[2]_i_1__0 
       (.I0(\clk_cnt_reg_n_0_[1] ),
        .I1(\clk_cnt_reg_n_0_[0] ),
        .I2(\clk_cnt_reg_n_0_[2] ),
        .I3(\clk_cnt[10]_i_5_n_0 ),
        .O(\clk_cnt[2]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h7F800000)) 
    \clk_cnt[3]_i_1__0 
       (.I0(\clk_cnt_reg_n_0_[2] ),
        .I1(\clk_cnt_reg_n_0_[0] ),
        .I2(\clk_cnt_reg_n_0_[1] ),
        .I3(\clk_cnt_reg_n_0_[3] ),
        .I4(\clk_cnt[10]_i_5_n_0 ),
        .O(\clk_cnt[3]_i_1__0_n_0 ));
  LUT5 #(
    .INIT(32'h7F800000)) 
    \clk_cnt[4]_i_1__0 
       (.I0(\clk_cnt[4]_i_2_n_0 ),
        .I1(\clk_cnt_reg_n_0_[2] ),
        .I2(\clk_cnt_reg_n_0_[3] ),
        .I3(\clk_cnt_reg_n_0_[4] ),
        .I4(\clk_cnt[10]_i_5_n_0 ),
        .O(\clk_cnt[4]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \clk_cnt[4]_i_2 
       (.I0(\clk_cnt_reg_n_0_[0] ),
        .I1(\clk_cnt_reg_n_0_[1] ),
        .O(\clk_cnt[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'h7800)) 
    \clk_cnt[5]_i_1__0 
       (.I0(\clk_cnt_reg_n_0_[4] ),
        .I1(\clk_cnt[7]_i_2__0_n_0 ),
        .I2(\clk_cnt_reg_n_0_[5] ),
        .I3(\clk_cnt[10]_i_5_n_0 ),
        .O(\clk_cnt[5]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'h7F800000)) 
    \clk_cnt[6]_i_1__0 
       (.I0(\clk_cnt[7]_i_2__0_n_0 ),
        .I1(\clk_cnt_reg_n_0_[4] ),
        .I2(\clk_cnt_reg_n_0_[5] ),
        .I3(\clk_cnt_reg_n_0_[6] ),
        .I4(\clk_cnt[10]_i_5_n_0 ),
        .O(\clk_cnt[6]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h7FFF800000000000)) 
    \clk_cnt[7]_i_1__0 
       (.I0(\clk_cnt_reg_n_0_[5] ),
        .I1(\clk_cnt_reg_n_0_[6] ),
        .I2(\clk_cnt[7]_i_2__0_n_0 ),
        .I3(\clk_cnt_reg_n_0_[4] ),
        .I4(\clk_cnt_reg_n_0_[7] ),
        .I5(\clk_cnt[10]_i_5_n_0 ),
        .O(\clk_cnt[7]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \clk_cnt[7]_i_2__0 
       (.I0(\clk_cnt_reg_n_0_[3] ),
        .I1(\clk_cnt_reg_n_0_[2] ),
        .I2(\clk_cnt_reg_n_0_[1] ),
        .I3(\clk_cnt_reg_n_0_[0] ),
        .O(\clk_cnt[7]_i_2__0_n_0 ));
  LUT6 #(
    .INIT(64'h606060606060FF60)) 
    \clk_cnt[8]_i_1__0 
       (.I0(\clk_cnt[8]_i_2__0_n_0 ),
        .I1(\clk_cnt_reg_n_0_[8] ),
        .I2(\clk_cnt[10]_i_5_n_0 ),
        .I3(rx_sync),
        .I4(state__0[0]),
        .I5(state__0[1]),
        .O(\clk_cnt[8]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h0000000080000000)) 
    \clk_cnt[8]_i_2__0 
       (.I0(\clk_cnt_reg_n_0_[2] ),
        .I1(\clk_cnt_reg_n_0_[3] ),
        .I2(\clk_cnt_reg_n_0_[6] ),
        .I3(\clk_cnt_reg_n_0_[5] ),
        .I4(\clk_cnt_reg_n_0_[0] ),
        .I5(\clk_cnt[10]_i_3__0_n_0 ),
        .O(\clk_cnt[8]_i_2__0_n_0 ));
  LUT4 #(
    .INIT(16'hB400)) 
    \clk_cnt[9]_i_1__0 
       (.I0(\clk_cnt[10]_i_3__0_n_0 ),
        .I1(\clk_cnt[9]_i_2__0_n_0 ),
        .I2(\clk_cnt_reg_n_0_[9] ),
        .I3(\clk_cnt[10]_i_5_n_0 ),
        .O(\clk_cnt[9]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \clk_cnt[9]_i_2__0 
       (.I0(\clk_cnt_reg_n_0_[5] ),
        .I1(\clk_cnt_reg_n_0_[8] ),
        .I2(\clk_cnt_reg_n_0_[0] ),
        .I3(\clk_cnt_reg_n_0_[6] ),
        .I4(\clk_cnt_reg_n_0_[3] ),
        .I5(\clk_cnt_reg_n_0_[2] ),
        .O(\clk_cnt[9]_i_2__0_n_0 ));
  FDCE \clk_cnt_reg[0] 
       (.C(s00_axi_aclk),
        .CE(clk_cnt),
        .CLR(SR),
        .D(\clk_cnt[0]_i_1__0_n_0 ),
        .Q(\clk_cnt_reg_n_0_[0] ));
  FDCE \clk_cnt_reg[10] 
       (.C(s00_axi_aclk),
        .CE(clk_cnt),
        .CLR(SR),
        .D(\clk_cnt[10]_i_2__0_n_0 ),
        .Q(\clk_cnt_reg_n_0_[10] ));
  FDCE \clk_cnt_reg[1] 
       (.C(s00_axi_aclk),
        .CE(clk_cnt),
        .CLR(SR),
        .D(\clk_cnt[1]_i_1__0_n_0 ),
        .Q(\clk_cnt_reg_n_0_[1] ));
  FDCE \clk_cnt_reg[2] 
       (.C(s00_axi_aclk),
        .CE(clk_cnt),
        .CLR(SR),
        .D(\clk_cnt[2]_i_1__0_n_0 ),
        .Q(\clk_cnt_reg_n_0_[2] ));
  FDCE \clk_cnt_reg[3] 
       (.C(s00_axi_aclk),
        .CE(clk_cnt),
        .CLR(SR),
        .D(\clk_cnt[3]_i_1__0_n_0 ),
        .Q(\clk_cnt_reg_n_0_[3] ));
  FDCE \clk_cnt_reg[4] 
       (.C(s00_axi_aclk),
        .CE(clk_cnt),
        .CLR(SR),
        .D(\clk_cnt[4]_i_1__0_n_0 ),
        .Q(\clk_cnt_reg_n_0_[4] ));
  FDCE \clk_cnt_reg[5] 
       (.C(s00_axi_aclk),
        .CE(clk_cnt),
        .CLR(SR),
        .D(\clk_cnt[5]_i_1__0_n_0 ),
        .Q(\clk_cnt_reg_n_0_[5] ));
  FDCE \clk_cnt_reg[6] 
       (.C(s00_axi_aclk),
        .CE(clk_cnt),
        .CLR(SR),
        .D(\clk_cnt[6]_i_1__0_n_0 ),
        .Q(\clk_cnt_reg_n_0_[6] ));
  FDCE \clk_cnt_reg[7] 
       (.C(s00_axi_aclk),
        .CE(clk_cnt),
        .CLR(SR),
        .D(\clk_cnt[7]_i_1__0_n_0 ),
        .Q(\clk_cnt_reg_n_0_[7] ));
  FDCE \clk_cnt_reg[8] 
       (.C(s00_axi_aclk),
        .CE(clk_cnt),
        .CLR(SR),
        .D(\clk_cnt[8]_i_1__0_n_0 ),
        .Q(\clk_cnt_reg_n_0_[8] ));
  FDCE \clk_cnt_reg[9] 
       (.C(s00_axi_aclk),
        .CE(clk_cnt),
        .CLR(SR),
        .D(\clk_cnt[9]_i_1__0_n_0 ),
        .Q(\clk_cnt_reg_n_0_[9] ));
  LUT6 #(
    .INIT(64'hFFFEFFFF00020000)) 
    \rx_data_r[0]_i_1 
       (.I0(rx_sync),
        .I1(\bit_idx_reg_n_0_[2] ),
        .I2(\bit_idx_reg_n_0_[1] ),
        .I3(\bit_idx_reg_n_0_[0] ),
        .I4(\rx_data_r[7]_i_2_n_0 ),
        .I5(D[0]),
        .O(\rx_data_r[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFBFFFF00080000)) 
    \rx_data_r[1]_i_1 
       (.I0(rx_sync),
        .I1(\bit_idx_reg_n_0_[0] ),
        .I2(\bit_idx_reg_n_0_[1] ),
        .I3(\bit_idx_reg_n_0_[2] ),
        .I4(\rx_data_r[7]_i_2_n_0 ),
        .I5(D[1]),
        .O(\rx_data_r[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFEFFFFF00200000)) 
    \rx_data_r[2]_i_1 
       (.I0(rx_sync),
        .I1(\bit_idx_reg_n_0_[2] ),
        .I2(\bit_idx_reg_n_0_[1] ),
        .I3(\bit_idx_reg_n_0_[0] ),
        .I4(\rx_data_r[7]_i_2_n_0 ),
        .I5(D[2]),
        .O(\rx_data_r[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEFFFFFFF20000000)) 
    \rx_data_r[3]_i_1 
       (.I0(rx_sync),
        .I1(\bit_idx_reg_n_0_[2] ),
        .I2(\bit_idx_reg_n_0_[0] ),
        .I3(\bit_idx_reg_n_0_[1] ),
        .I4(\rx_data_r[7]_i_2_n_0 ),
        .I5(D[3]),
        .O(\rx_data_r[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFEFFFFF00200000)) 
    \rx_data_r[4]_i_1 
       (.I0(rx_sync),
        .I1(\bit_idx_reg_n_0_[1] ),
        .I2(\bit_idx_reg_n_0_[2] ),
        .I3(\bit_idx_reg_n_0_[0] ),
        .I4(\rx_data_r[7]_i_2_n_0 ),
        .I5(D[4]),
        .O(\rx_data_r[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFBFFFFF00800000)) 
    \rx_data_r[5]_i_1 
       (.I0(rx_sync),
        .I1(\bit_idx_reg_n_0_[0] ),
        .I2(\bit_idx_reg_n_0_[2] ),
        .I3(\bit_idx_reg_n_0_[1] ),
        .I4(\rx_data_r[7]_i_2_n_0 ),
        .I5(D[5]),
        .O(\rx_data_r[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFBFFFFF00800000)) 
    \rx_data_r[6]_i_1 
       (.I0(rx_sync),
        .I1(\bit_idx_reg_n_0_[2] ),
        .I2(\bit_idx_reg_n_0_[1] ),
        .I3(\bit_idx_reg_n_0_[0] ),
        .I4(\rx_data_r[7]_i_2_n_0 ),
        .I5(D[6]),
        .O(\rx_data_r[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBFFFFFFF80000000)) 
    \rx_data_r[7]_i_1 
       (.I0(rx_sync),
        .I1(\rx_data_r[7]_i_2_n_0 ),
        .I2(\bit_idx_reg_n_0_[2] ),
        .I3(\bit_idx_reg_n_0_[0] ),
        .I4(\bit_idx_reg_n_0_[1] ),
        .I5(D[7]),
        .O(\rx_data_r[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000010000)) 
    \rx_data_r[7]_i_2 
       (.I0(\FSM_sequential_state[1]_i_5_n_0 ),
        .I1(\clk_cnt_reg_n_0_[6] ),
        .I2(\clk_cnt_reg_n_0_[9] ),
        .I3(\clk_cnt[10]_i_3__0_n_0 ),
        .I4(\rx_data_r[7]_i_3_n_0 ),
        .I5(state__0[0]),
        .O(\rx_data_r[7]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rx_data_r[7]_i_3 
       (.I0(state__0[1]),
        .I1(\clk_cnt_reg_n_0_[0] ),
        .O(\rx_data_r[7]_i_3_n_0 ));
  FDCE \rx_data_r_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(SR),
        .D(\rx_data_r[0]_i_1_n_0 ),
        .Q(D[0]));
  FDCE \rx_data_r_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(SR),
        .D(\rx_data_r[1]_i_1_n_0 ),
        .Q(D[1]));
  FDCE \rx_data_r_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(SR),
        .D(\rx_data_r[2]_i_1_n_0 ),
        .Q(D[2]));
  FDCE \rx_data_r_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(SR),
        .D(\rx_data_r[3]_i_1_n_0 ),
        .Q(D[3]));
  FDCE \rx_data_r_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(SR),
        .D(\rx_data_r[4]_i_1_n_0 ),
        .Q(D[4]));
  FDCE \rx_data_r_reg[5] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(SR),
        .D(\rx_data_r[5]_i_1_n_0 ),
        .Q(D[5]));
  FDCE \rx_data_r_reg[6] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(SR),
        .D(\rx_data_r[6]_i_1_n_0 ),
        .Q(D[6]));
  FDCE \rx_data_r_reg[7] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(SR),
        .D(\rx_data_r[7]_i_1_n_0 ),
        .Q(D[7]));
  LUT6 #(
    .INIT(64'hFFFFFFF011000000)) 
    rx_done_r_i_1
       (.I0(\clk_cnt_reg_n_0_[0] ),
        .I1(\clk_cnt[0]_i_2_n_0 ),
        .I2(rx_sync),
        .I3(state__0[0]),
        .I4(state__0[1]),
        .I5(rx_done),
        .O(rx_done_r_i_1_n_0));
  FDCE rx_done_r_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(SR),
        .D(rx_done_r_i_1_n_0),
        .Q(rx_done));
  FDPE rx_sync0_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rx),
        .PRE(SR),
        .Q(rx_sync0));
  FDPE rx_sync_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rx_sync0),
        .PRE(SR),
        .Q(rx_sync));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_tx
   (tx_busy_r,
    tx,
    tx_start,
    s00_axi_aclk,
    SR,
    \tx_data_r_reg[7]_0 );
  output tx_busy_r;
  output tx;
  input tx_start;
  input s00_axi_aclk;
  input [0:0]SR;
  input [7:0]\tx_data_r_reg[7]_0 ;

  wire \FSM_sequential_state[0]_i_1_n_0 ;
  wire \FSM_sequential_state[0]_i_2_n_0 ;
  wire \FSM_sequential_state[1]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_2_n_0 ;
  wire [0:0]SR;
  wire \bit_idx[0]_i_1_n_0 ;
  wire \bit_idx[1]_i_1_n_0 ;
  wire \bit_idx[2]_i_1_n_0 ;
  wire \bit_idx_reg_n_0_[0] ;
  wire \bit_idx_reg_n_0_[1] ;
  wire \bit_idx_reg_n_0_[2] ;
  wire [10:0]clk_cnt;
  wire \clk_cnt[10]_i_1_n_0 ;
  wire \clk_cnt[10]_i_3_n_0 ;
  wire \clk_cnt[10]_i_4_n_0 ;
  wire \clk_cnt[6]_i_2_n_0 ;
  wire \clk_cnt[6]_i_3_n_0 ;
  wire \clk_cnt[7]_i_2_n_0 ;
  wire \clk_cnt[8]_i_2_n_0 ;
  wire \clk_cnt[9]_i_2_n_0 ;
  wire \clk_cnt_reg_n_0_[0] ;
  wire \clk_cnt_reg_n_0_[10] ;
  wire \clk_cnt_reg_n_0_[1] ;
  wire \clk_cnt_reg_n_0_[2] ;
  wire \clk_cnt_reg_n_0_[3] ;
  wire \clk_cnt_reg_n_0_[4] ;
  wire \clk_cnt_reg_n_0_[5] ;
  wire \clk_cnt_reg_n_0_[6] ;
  wire \clk_cnt_reg_n_0_[7] ;
  wire \clk_cnt_reg_n_0_[8] ;
  wire \clk_cnt_reg_n_0_[9] ;
  wire s00_axi_aclk;
  wire [0:0]state__0;
  wire tx;
  wire tx_busy_r;
  wire [7:0]tx_data_r;
  wire tx_data_r_0;
  wire [7:0]\tx_data_r_reg[7]_0 ;
  wire tx_done_r;
  wire tx_r;
  wire tx_r_i_3_n_0;
  wire tx_r_i_4_n_0;
  wire tx_r_i_5_n_0;
  wire tx_r_i_6_n_0;
  wire tx_start;

  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'hF0F0222E)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(tx_start),
        .I1(tx_done_r),
        .I2(\FSM_sequential_state[1]_i_2_n_0 ),
        .I3(\FSM_sequential_state[0]_i_2_n_0 ),
        .I4(state__0),
        .O(\FSM_sequential_state[0]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h7F)) 
    \FSM_sequential_state[0]_i_2 
       (.I0(\bit_idx_reg_n_0_[1] ),
        .I1(\bit_idx_reg_n_0_[0] ),
        .I2(\bit_idx_reg_n_0_[2] ),
        .O(\FSM_sequential_state[0]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hB4)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(\FSM_sequential_state[1]_i_2_n_0 ),
        .I1(state__0),
        .I2(tx_done_r),
        .O(\FSM_sequential_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \FSM_sequential_state[1]_i_2 
       (.I0(\clk_cnt_reg_n_0_[3] ),
        .I1(\clk_cnt_reg_n_0_[4] ),
        .I2(\clk_cnt_reg_n_0_[10] ),
        .I3(\clk_cnt_reg_n_0_[7] ),
        .I4(\clk_cnt_reg_n_0_[2] ),
        .I5(\clk_cnt[10]_i_4_n_0 ),
        .O(\FSM_sequential_state[1]_i_2_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:00,S_START:01,S_DATA:10,S_STOP:11" *) 
  FDCE \FSM_sequential_state_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(SR),
        .D(\FSM_sequential_state[0]_i_1_n_0 ),
        .Q(state__0));
  (* FSM_ENCODED_STATES = "S_IDLE:00,S_START:01,S_DATA:10,S_STOP:11" *) 
  FDCE \FSM_sequential_state_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(SR),
        .D(\FSM_sequential_state[1]_i_1_n_0 ),
        .Q(tx_done_r));
  LUT6 #(
    .INIT(64'hCCCCCCB3CC00CCCC)) 
    \bit_idx[0]_i_1 
       (.I0(\bit_idx_reg_n_0_[2] ),
        .I1(\bit_idx_reg_n_0_[0] ),
        .I2(\bit_idx_reg_n_0_[1] ),
        .I3(\FSM_sequential_state[1]_i_2_n_0 ),
        .I4(state__0),
        .I5(tx_done_r),
        .O(\bit_idx[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hF0F0F0BCF000F0F0)) 
    \bit_idx[1]_i_1 
       (.I0(\bit_idx_reg_n_0_[2] ),
        .I1(\bit_idx_reg_n_0_[0] ),
        .I2(\bit_idx_reg_n_0_[1] ),
        .I3(\FSM_sequential_state[1]_i_2_n_0 ),
        .I4(state__0),
        .I5(tx_done_r),
        .O(\bit_idx[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAEAAA00AAAA)) 
    \bit_idx[2]_i_1 
       (.I0(\bit_idx_reg_n_0_[2] ),
        .I1(\bit_idx_reg_n_0_[0] ),
        .I2(\bit_idx_reg_n_0_[1] ),
        .I3(\FSM_sequential_state[1]_i_2_n_0 ),
        .I4(state__0),
        .I5(tx_done_r),
        .O(\bit_idx[2]_i_1_n_0 ));
  FDCE \bit_idx_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(SR),
        .D(\bit_idx[0]_i_1_n_0 ),
        .Q(\bit_idx_reg_n_0_[0] ));
  FDCE \bit_idx_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(SR),
        .D(\bit_idx[1]_i_1_n_0 ),
        .Q(\bit_idx_reg_n_0_[1] ));
  FDCE \bit_idx_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .CLR(SR),
        .D(\bit_idx[2]_i_1_n_0 ),
        .Q(\bit_idx_reg_n_0_[2] ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'h0E)) 
    \clk_cnt[0]_i_1 
       (.I0(tx_done_r),
        .I1(state__0),
        .I2(\clk_cnt_reg_n_0_[0] ),
        .O(clk_cnt[0]));
  LUT3 #(
    .INIT(8'hFE)) 
    \clk_cnt[10]_i_1 
       (.I0(tx_done_r),
        .I1(state__0),
        .I2(tx_start),
        .O(\clk_cnt[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hE000E00000E0E000)) 
    \clk_cnt[10]_i_2 
       (.I0(state__0),
        .I1(tx_done_r),
        .I2(\FSM_sequential_state[1]_i_2_n_0 ),
        .I3(\clk_cnt_reg_n_0_[10] ),
        .I4(\clk_cnt[10]_i_3_n_0 ),
        .I5(\clk_cnt[10]_i_4_n_0 ),
        .O(clk_cnt[10]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \clk_cnt[10]_i_3 
       (.I0(\clk_cnt_reg_n_0_[4] ),
        .I1(\clk_cnt_reg_n_0_[2] ),
        .I2(\clk_cnt_reg_n_0_[3] ),
        .I3(\clk_cnt_reg_n_0_[7] ),
        .O(\clk_cnt[10]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \clk_cnt[10]_i_4 
       (.I0(\clk_cnt_reg_n_0_[8] ),
        .I1(\clk_cnt_reg_n_0_[5] ),
        .I2(\clk_cnt_reg_n_0_[0] ),
        .I3(\clk_cnt_reg_n_0_[1] ),
        .I4(\clk_cnt_reg_n_0_[6] ),
        .I5(\clk_cnt_reg_n_0_[9] ),
        .O(\clk_cnt[10]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT5 #(
    .INIT(32'h00E0E000)) 
    \clk_cnt[1]_i_1 
       (.I0(state__0),
        .I1(tx_done_r),
        .I2(\FSM_sequential_state[1]_i_2_n_0 ),
        .I3(\clk_cnt_reg_n_0_[1] ),
        .I4(\clk_cnt_reg_n_0_[0] ),
        .O(clk_cnt[1]));
  LUT6 #(
    .INIT(64'h00E0E000E000E000)) 
    \clk_cnt[2]_i_1 
       (.I0(state__0),
        .I1(tx_done_r),
        .I2(\FSM_sequential_state[1]_i_2_n_0 ),
        .I3(\clk_cnt_reg_n_0_[2] ),
        .I4(\clk_cnt_reg_n_0_[0] ),
        .I5(\clk_cnt_reg_n_0_[1] ),
        .O(clk_cnt[2]));
  LUT6 #(
    .INIT(64'hE000E00000E0E000)) 
    \clk_cnt[3]_i_1 
       (.I0(state__0),
        .I1(tx_done_r),
        .I2(\FSM_sequential_state[1]_i_2_n_0 ),
        .I3(\clk_cnt_reg_n_0_[3] ),
        .I4(\clk_cnt_reg_n_0_[2] ),
        .I5(\clk_cnt[6]_i_3_n_0 ),
        .O(clk_cnt[3]));
  LUT6 #(
    .INIT(64'h8080808008808080)) 
    \clk_cnt[4]_i_1 
       (.I0(\clk_cnt[6]_i_2_n_0 ),
        .I1(\FSM_sequential_state[1]_i_2_n_0 ),
        .I2(\clk_cnt_reg_n_0_[4] ),
        .I3(\clk_cnt_reg_n_0_[3] ),
        .I4(\clk_cnt_reg_n_0_[2] ),
        .I5(\clk_cnt[6]_i_3_n_0 ),
        .O(clk_cnt[4]));
  LUT6 #(
    .INIT(64'hE000E00000E0E000)) 
    \clk_cnt[5]_i_1 
       (.I0(state__0),
        .I1(tx_done_r),
        .I2(\FSM_sequential_state[1]_i_2_n_0 ),
        .I3(\clk_cnt_reg_n_0_[5] ),
        .I4(\clk_cnt[7]_i_2_n_0 ),
        .I5(\clk_cnt[6]_i_3_n_0 ),
        .O(clk_cnt[5]));
  LUT6 #(
    .INIT(64'h8080808008808080)) 
    \clk_cnt[6]_i_1 
       (.I0(\clk_cnt[6]_i_2_n_0 ),
        .I1(\FSM_sequential_state[1]_i_2_n_0 ),
        .I2(\clk_cnt_reg_n_0_[6] ),
        .I3(\clk_cnt[7]_i_2_n_0 ),
        .I4(\clk_cnt_reg_n_0_[5] ),
        .I5(\clk_cnt[6]_i_3_n_0 ),
        .O(clk_cnt[6]));
  LUT2 #(
    .INIT(4'hE)) 
    \clk_cnt[6]_i_2 
       (.I0(state__0),
        .I1(tx_done_r),
        .O(\clk_cnt[6]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \clk_cnt[6]_i_3 
       (.I0(\clk_cnt_reg_n_0_[0] ),
        .I1(\clk_cnt_reg_n_0_[1] ),
        .O(\clk_cnt[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hE000E00000E0E000)) 
    \clk_cnt[7]_i_1 
       (.I0(state__0),
        .I1(tx_done_r),
        .I2(\FSM_sequential_state[1]_i_2_n_0 ),
        .I3(\clk_cnt_reg_n_0_[7] ),
        .I4(\clk_cnt[7]_i_2_n_0 ),
        .I5(\clk_cnt[8]_i_2_n_0 ),
        .O(clk_cnt[7]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \clk_cnt[7]_i_2 
       (.I0(\clk_cnt_reg_n_0_[3] ),
        .I1(\clk_cnt_reg_n_0_[2] ),
        .I2(\clk_cnt_reg_n_0_[4] ),
        .O(\clk_cnt[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hE000E00000E0E000)) 
    \clk_cnt[8]_i_1 
       (.I0(state__0),
        .I1(tx_done_r),
        .I2(\FSM_sequential_state[1]_i_2_n_0 ),
        .I3(\clk_cnt_reg_n_0_[8] ),
        .I4(\clk_cnt[10]_i_3_n_0 ),
        .I5(\clk_cnt[8]_i_2_n_0 ),
        .O(clk_cnt[8]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \clk_cnt[8]_i_2 
       (.I0(\clk_cnt_reg_n_0_[5] ),
        .I1(\clk_cnt_reg_n_0_[0] ),
        .I2(\clk_cnt_reg_n_0_[1] ),
        .I3(\clk_cnt_reg_n_0_[6] ),
        .O(\clk_cnt[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hE000E00000E0E000)) 
    \clk_cnt[9]_i_1 
       (.I0(state__0),
        .I1(tx_done_r),
        .I2(\FSM_sequential_state[1]_i_2_n_0 ),
        .I3(\clk_cnt_reg_n_0_[9] ),
        .I4(\clk_cnt[10]_i_3_n_0 ),
        .I5(\clk_cnt[9]_i_2_n_0 ),
        .O(clk_cnt[9]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \clk_cnt[9]_i_2 
       (.I0(\clk_cnt_reg_n_0_[6] ),
        .I1(\clk_cnt_reg_n_0_[1] ),
        .I2(\clk_cnt_reg_n_0_[0] ),
        .I3(\clk_cnt_reg_n_0_[5] ),
        .I4(\clk_cnt_reg_n_0_[8] ),
        .O(\clk_cnt[9]_i_2_n_0 ));
  FDCE \clk_cnt_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\clk_cnt[10]_i_1_n_0 ),
        .CLR(SR),
        .D(clk_cnt[0]),
        .Q(\clk_cnt_reg_n_0_[0] ));
  FDCE \clk_cnt_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\clk_cnt[10]_i_1_n_0 ),
        .CLR(SR),
        .D(clk_cnt[10]),
        .Q(\clk_cnt_reg_n_0_[10] ));
  FDCE \clk_cnt_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\clk_cnt[10]_i_1_n_0 ),
        .CLR(SR),
        .D(clk_cnt[1]),
        .Q(\clk_cnt_reg_n_0_[1] ));
  FDCE \clk_cnt_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\clk_cnt[10]_i_1_n_0 ),
        .CLR(SR),
        .D(clk_cnt[2]),
        .Q(\clk_cnt_reg_n_0_[2] ));
  FDCE \clk_cnt_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\clk_cnt[10]_i_1_n_0 ),
        .CLR(SR),
        .D(clk_cnt[3]),
        .Q(\clk_cnt_reg_n_0_[3] ));
  FDCE \clk_cnt_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\clk_cnt[10]_i_1_n_0 ),
        .CLR(SR),
        .D(clk_cnt[4]),
        .Q(\clk_cnt_reg_n_0_[4] ));
  FDCE \clk_cnt_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\clk_cnt[10]_i_1_n_0 ),
        .CLR(SR),
        .D(clk_cnt[5]),
        .Q(\clk_cnt_reg_n_0_[5] ));
  FDCE \clk_cnt_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\clk_cnt[10]_i_1_n_0 ),
        .CLR(SR),
        .D(clk_cnt[6]),
        .Q(\clk_cnt_reg_n_0_[6] ));
  FDCE \clk_cnt_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\clk_cnt[10]_i_1_n_0 ),
        .CLR(SR),
        .D(clk_cnt[7]),
        .Q(\clk_cnt_reg_n_0_[7] ));
  FDCE \clk_cnt_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\clk_cnt[10]_i_1_n_0 ),
        .CLR(SR),
        .D(clk_cnt[8]),
        .Q(\clk_cnt_reg_n_0_[8] ));
  FDCE \clk_cnt_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\clk_cnt[10]_i_1_n_0 ),
        .CLR(SR),
        .D(clk_cnt[9]),
        .Q(\clk_cnt_reg_n_0_[9] ));
  LUT2 #(
    .INIT(4'h1)) 
    tx_busy_r_i_1
       (.I0(tx_done_r),
        .I1(state__0),
        .O(tx_data_r_0));
  FDCE tx_busy_r_reg
       (.C(s00_axi_aclk),
        .CE(tx_data_r_0),
        .CLR(SR),
        .D(tx_start),
        .Q(tx_busy_r));
  FDCE \tx_data_r_reg[0] 
       (.C(s00_axi_aclk),
        .CE(tx_data_r_0),
        .CLR(SR),
        .D(\tx_data_r_reg[7]_0 [0]),
        .Q(tx_data_r[0]));
  FDCE \tx_data_r_reg[1] 
       (.C(s00_axi_aclk),
        .CE(tx_data_r_0),
        .CLR(SR),
        .D(\tx_data_r_reg[7]_0 [1]),
        .Q(tx_data_r[1]));
  FDCE \tx_data_r_reg[2] 
       (.C(s00_axi_aclk),
        .CE(tx_data_r_0),
        .CLR(SR),
        .D(\tx_data_r_reg[7]_0 [2]),
        .Q(tx_data_r[2]));
  FDCE \tx_data_r_reg[3] 
       (.C(s00_axi_aclk),
        .CE(tx_data_r_0),
        .CLR(SR),
        .D(\tx_data_r_reg[7]_0 [3]),
        .Q(tx_data_r[3]));
  FDCE \tx_data_r_reg[4] 
       (.C(s00_axi_aclk),
        .CE(tx_data_r_0),
        .CLR(SR),
        .D(\tx_data_r_reg[7]_0 [4]),
        .Q(tx_data_r[4]));
  FDCE \tx_data_r_reg[5] 
       (.C(s00_axi_aclk),
        .CE(tx_data_r_0),
        .CLR(SR),
        .D(\tx_data_r_reg[7]_0 [5]),
        .Q(tx_data_r[5]));
  FDCE \tx_data_r_reg[6] 
       (.C(s00_axi_aclk),
        .CE(tx_data_r_0),
        .CLR(SR),
        .D(\tx_data_r_reg[7]_0 [6]),
        .Q(tx_data_r[6]));
  FDCE \tx_data_r_reg[7] 
       (.C(s00_axi_aclk),
        .CE(tx_data_r_0),
        .CLR(SR),
        .D(\tx_data_r_reg[7]_0 [7]),
        .Q(tx_data_r[7]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFEFEFF)) 
    tx_r_i_1
       (.I0(tx_r_i_3_n_0),
        .I1(tx_r_i_4_n_0),
        .I2(tx_r_i_5_n_0),
        .I3(state__0),
        .I4(tx_done_r),
        .I5(tx_r_i_6_n_0),
        .O(tx_r));
  LUT6 #(
    .INIT(64'h0404040000000400)) 
    tx_r_i_3
       (.I0(\bit_idx_reg_n_0_[1] ),
        .I1(tx_done_r),
        .I2(\bit_idx_reg_n_0_[0] ),
        .I3(tx_data_r[0]),
        .I4(\bit_idx_reg_n_0_[2] ),
        .I5(tx_data_r[4]),
        .O(tx_r_i_3_n_0));
  LUT6 #(
    .INIT(64'h4040400000004000)) 
    tx_r_i_4
       (.I0(\bit_idx_reg_n_0_[1] ),
        .I1(\bit_idx_reg_n_0_[0] ),
        .I2(tx_done_r),
        .I3(tx_data_r[1]),
        .I4(\bit_idx_reg_n_0_[2] ),
        .I5(tx_data_r[5]),
        .O(tx_r_i_4_n_0));
  LUT6 #(
    .INIT(64'h80C0800000000000)) 
    tx_r_i_5
       (.I0(tx_data_r[7]),
        .I1(\bit_idx_reg_n_0_[0] ),
        .I2(\bit_idx_reg_n_0_[1] ),
        .I3(\bit_idx_reg_n_0_[2] ),
        .I4(tx_data_r[3]),
        .I5(tx_done_r),
        .O(tx_r_i_5_n_0));
  LUT6 #(
    .INIT(64'h0808080000000800)) 
    tx_r_i_6
       (.I0(\bit_idx_reg_n_0_[1] ),
        .I1(tx_done_r),
        .I2(\bit_idx_reg_n_0_[0] ),
        .I3(tx_data_r[2]),
        .I4(\bit_idx_reg_n_0_[2] ),
        .I5(tx_data_r[6]),
        .O(tx_r_i_6_n_0));
  FDPE tx_r_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(tx_r),
        .PRE(SR),
        .Q(tx));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_v1_0
   (s00_axi_awready,
    s00_axi_wready,
    s00_axi_arready,
    s00_axi_rdata,
    tx,
    axi_rvalid_reg,
    intr,
    s00_axi_bvalid,
    s00_axi_wvalid,
    s00_axi_awvalid,
    s00_axi_aclk,
    s00_axi_awaddr,
    s00_axi_wdata,
    s00_axi_araddr,
    s00_axi_arvalid,
    rx,
    s00_axi_aresetn,
    s00_axi_bready,
    s00_axi_rready);
  output s00_axi_awready;
  output s00_axi_wready;
  output s00_axi_arready;
  output [31:0]s00_axi_rdata;
  output tx;
  output axi_rvalid_reg;
  output intr;
  output s00_axi_bvalid;
  input s00_axi_wvalid;
  input s00_axi_awvalid;
  input s00_axi_aclk;
  input [1:0]s00_axi_awaddr;
  input [31:0]s00_axi_wdata;
  input [1:0]s00_axi_araddr;
  input s00_axi_arvalid;
  input rx;
  input s00_axi_aresetn;
  input s00_axi_bready;
  input s00_axi_rready;

  wire axi_rvalid_reg;
  wire intr;
  wire rx;
  wire rx_done;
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
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wready;
  wire s00_axi_wvalid;
  wire tx;
  wire tx_busy_r;
  wire tx_start;
  wire [7:0]uart_rdr;
  wire uart_v1_0_S00_AXI_inst_n_1;
  wire uart_v1_0_S00_AXI_inst_n_10;
  wire uart_v1_0_S00_AXI_inst_n_11;
  wire uart_v1_0_S00_AXI_inst_n_12;
  wire uart_v1_0_S00_AXI_inst_n_13;
  wire uart_v1_0_S00_AXI_inst_n_14;
  wire uart_v1_0_S00_AXI_inst_n_15;
  wire uart_v1_0_S00_AXI_inst_n_8;
  wire uart_v1_0_S00_AXI_inst_n_9;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart u_uart
       (.D(uart_rdr),
        .SR(uart_v1_0_S00_AXI_inst_n_1),
        .rx(rx),
        .rx_done(rx_done),
        .s00_axi_aclk(s00_axi_aclk),
        .tx(tx),
        .tx_busy_r(tx_busy_r),
        .\tx_data_r_reg[7] ({uart_v1_0_S00_AXI_inst_n_8,uart_v1_0_S00_AXI_inst_n_9,uart_v1_0_S00_AXI_inst_n_10,uart_v1_0_S00_AXI_inst_n_11,uart_v1_0_S00_AXI_inst_n_12,uart_v1_0_S00_AXI_inst_n_13,uart_v1_0_S00_AXI_inst_n_14,uart_v1_0_S00_AXI_inst_n_15}),
        .tx_start(tx_start));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_v1_0_S00_AXI uart_v1_0_S00_AXI_inst
       (.D(uart_rdr),
        .E(rx_done),
        .SR(uart_v1_0_S00_AXI_inst_n_1),
        .axi_arready_reg_0(s00_axi_arready),
        .axi_awready_reg_0(s00_axi_awready),
        .axi_rvalid_reg_0(axi_rvalid_reg),
        .axi_wready_reg_0(s00_axi_wready),
        .intr(intr),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata(s00_axi_rdata),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_wdata(s00_axi_wdata),
        .s00_axi_wvalid(s00_axi_wvalid),
        .tx_busy_r(tx_busy_r),
        .tx_start(tx_start),
        .\uart_tdr_reg[7]_0 ({uart_v1_0_S00_AXI_inst_n_8,uart_v1_0_S00_AXI_inst_n_9,uart_v1_0_S00_AXI_inst_n_10,uart_v1_0_S00_AXI_inst_n_11,uart_v1_0_S00_AXI_inst_n_12,uart_v1_0_S00_AXI_inst_n_13,uart_v1_0_S00_AXI_inst_n_14,uart_v1_0_S00_AXI_inst_n_15}));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_v1_0_S00_AXI
   (axi_awready_reg_0,
    SR,
    axi_wready_reg_0,
    tx_start,
    axi_arready_reg_0,
    s00_axi_bvalid,
    axi_rvalid_reg_0,
    intr,
    \uart_tdr_reg[7]_0 ,
    s00_axi_rdata,
    s00_axi_aclk,
    s00_axi_wvalid,
    s00_axi_awvalid,
    s00_axi_arvalid,
    E,
    s00_axi_aresetn,
    tx_busy_r,
    s00_axi_bready,
    s00_axi_rready,
    s00_axi_awaddr,
    s00_axi_wdata,
    s00_axi_araddr,
    D);
  output axi_awready_reg_0;
  output [0:0]SR;
  output axi_wready_reg_0;
  output tx_start;
  output axi_arready_reg_0;
  output s00_axi_bvalid;
  output axi_rvalid_reg_0;
  output intr;
  output [7:0]\uart_tdr_reg[7]_0 ;
  output [31:0]s00_axi_rdata;
  input s00_axi_aclk;
  input s00_axi_wvalid;
  input s00_axi_awvalid;
  input s00_axi_arvalid;
  input [0:0]E;
  input s00_axi_aresetn;
  input tx_busy_r;
  input s00_axi_bready;
  input s00_axi_rready;
  input [1:0]s00_axi_awaddr;
  input [31:0]s00_axi_wdata;
  input [1:0]s00_axi_araddr;
  input [7:0]D;

  wire [7:0]D;
  wire [0:0]E;
  wire [0:0]SR;
  wire aw_en_i_1_n_0;
  wire aw_en_reg_n_0;
  wire [3:2]axi_araddr;
  wire \axi_araddr[2]_i_1_n_0 ;
  wire \axi_araddr[3]_i_1_n_0 ;
  wire axi_arready0;
  wire axi_arready_reg_0;
  wire \axi_awaddr[2]_i_1_n_0 ;
  wire \axi_awaddr[3]_i_1_n_0 ;
  wire axi_awready_i_1_n_0;
  wire axi_awready_reg_0;
  wire axi_bvalid_i_1_n_0;
  wire axi_rvalid_i_1_n_0;
  wire axi_rvalid_reg_0;
  wire axi_wready0__0;
  wire axi_wready_reg_0;
  wire intr;
  wire [1:0]p_0_in;
  wire [7:7]p_1_out;
  wire [31:0]reg_data_out;
  wire rx_flag;
  wire rx_flag_i_1_n_0;
  wire rx_flag_i_2_n_0;
  wire rx_ie;
  wire s00_axi_aclk;
  wire [1:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arvalid;
  wire [1:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [31:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wvalid;
  wire slv_reg_rden;
  wire tx_busy_r;
  wire tx_start;
  wire tx_start_r3_out;
  wire [31:1]uart_cr;
  wire uart_cr_0;
  wire \uart_rdr_reg_n_0_[0] ;
  wire \uart_rdr_reg_n_0_[1] ;
  wire \uart_rdr_reg_n_0_[2] ;
  wire \uart_rdr_reg_n_0_[3] ;
  wire \uart_rdr_reg_n_0_[4] ;
  wire \uart_rdr_reg_n_0_[5] ;
  wire \uart_rdr_reg_n_0_[6] ;
  wire \uart_rdr_reg_n_0_[7] ;
  wire [7:0]uart_tdr;
  wire [7:0]\uart_tdr_reg[7]_0 ;

  LUT6 #(
    .INIT(64'hBFFF8CCC8CCC8CCC)) 
    aw_en_i_1
       (.I0(axi_awready_reg_0),
        .I1(aw_en_reg_n_0),
        .I2(s00_axi_awvalid),
        .I3(s00_axi_wvalid),
        .I4(s00_axi_bready),
        .I5(s00_axi_bvalid),
        .O(aw_en_i_1_n_0));
  FDSE aw_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(aw_en_i_1_n_0),
        .Q(aw_en_reg_n_0),
        .S(SR));
  LUT4 #(
    .INIT(16'hFB08)) 
    \axi_araddr[2]_i_1 
       (.I0(s00_axi_araddr[0]),
        .I1(s00_axi_arvalid),
        .I2(axi_arready_reg_0),
        .I3(axi_araddr[2]),
        .O(\axi_araddr[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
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
        .R(SR));
  FDRE \axi_araddr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[3]_i_1_n_0 ),
        .Q(axi_araddr[3]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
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
        .R(SR));
  LUT6 #(
    .INIT(64'hFFFFBFFF00008000)) 
    \axi_awaddr[2]_i_1 
       (.I0(s00_axi_awaddr[0]),
        .I1(s00_axi_wvalid),
        .I2(s00_axi_awvalid),
        .I3(aw_en_reg_n_0),
        .I4(axi_awready_reg_0),
        .I5(p_0_in[0]),
        .O(\axi_awaddr[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFBFFF00008000)) 
    \axi_awaddr[3]_i_1 
       (.I0(s00_axi_awaddr[1]),
        .I1(s00_axi_wvalid),
        .I2(s00_axi_awvalid),
        .I3(aw_en_reg_n_0),
        .I4(axi_awready_reg_0),
        .I5(p_0_in[1]),
        .O(\axi_awaddr[3]_i_1_n_0 ));
  FDRE \axi_awaddr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[2]_i_1_n_0 ),
        .Q(p_0_in[0]),
        .R(SR));
  FDRE \axi_awaddr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[3]_i_1_n_0 ),
        .Q(p_0_in[1]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT4 #(
    .INIT(16'h0080)) 
    axi_awready_i_1
       (.I0(s00_axi_wvalid),
        .I1(s00_axi_awvalid),
        .I2(aw_en_reg_n_0),
        .I3(axi_awready_reg_0),
        .O(axi_awready_i_1_n_0));
  FDRE axi_awready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_awready_i_1_n_0),
        .Q(axi_awready_reg_0),
        .R(SR));
  LUT6 #(
    .INIT(64'h0000FFFF80008000)) 
    axi_bvalid_i_1
       (.I0(s00_axi_wvalid),
        .I1(s00_axi_awvalid),
        .I2(axi_wready_reg_0),
        .I3(axi_awready_reg_0),
        .I4(s00_axi_bready),
        .I5(s00_axi_bvalid),
        .O(axi_bvalid_i_1_n_0));
  FDRE axi_bvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_bvalid_i_1_n_0),
        .Q(s00_axi_bvalid),
        .R(SR));
  LUT6 #(
    .INIT(64'hAAFFF0CCAA00F0CC)) 
    \axi_rdata[0]_i_1 
       (.I0(rx_ie),
        .I1(tx_busy_r),
        .I2(uart_tdr[0]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[3]),
        .I5(\uart_rdr_reg_n_0_[0] ),
        .O(reg_data_out[0]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[10]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[10]),
        .O(reg_data_out[10]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[11]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[11]),
        .O(reg_data_out[11]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[12]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[12]),
        .O(reg_data_out[12]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[13]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[13]),
        .O(reg_data_out[13]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[14]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[14]),
        .O(reg_data_out[14]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[15]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[15]),
        .O(reg_data_out[15]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[16]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[16]),
        .O(reg_data_out[16]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[17]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[17]),
        .O(reg_data_out[17]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[18]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[18]),
        .O(reg_data_out[18]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[19]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[19]),
        .O(reg_data_out[19]));
  LUT6 #(
    .INIT(64'hAAFFF0CCAA00F0CC)) 
    \axi_rdata[1]_i_1 
       (.I0(uart_cr[1]),
        .I1(rx_flag),
        .I2(uart_tdr[1]),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[3]),
        .I5(\uart_rdr_reg_n_0_[1] ),
        .O(reg_data_out[1]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[20]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[20]),
        .O(reg_data_out[20]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[21]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[21]),
        .O(reg_data_out[21]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[22]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[22]),
        .O(reg_data_out[22]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[23]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[23]),
        .O(reg_data_out[23]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[24]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[24]),
        .O(reg_data_out[24]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[25]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[25]),
        .O(reg_data_out[25]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[26]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[26]),
        .O(reg_data_out[26]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[27]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[27]),
        .O(reg_data_out[27]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[28]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[28]),
        .O(reg_data_out[28]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[29]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[29]),
        .O(reg_data_out[29]));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \axi_rdata[2]_i_1 
       (.I0(uart_cr[2]),
        .I1(uart_tdr[2]),
        .I2(axi_araddr[2]),
        .I3(axi_araddr[3]),
        .I4(\uart_rdr_reg_n_0_[2] ),
        .O(reg_data_out[2]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[30]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[30]),
        .O(reg_data_out[30]));
  LUT3 #(
    .INIT(8'h40)) 
    \axi_rdata[31]_i_1 
       (.I0(axi_rvalid_reg_0),
        .I1(s00_axi_arvalid),
        .I2(axi_arready_reg_0),
        .O(slv_reg_rden));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[31]_i_2 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[31]),
        .O(reg_data_out[31]));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \axi_rdata[3]_i_1 
       (.I0(uart_cr[3]),
        .I1(uart_tdr[3]),
        .I2(axi_araddr[2]),
        .I3(axi_araddr[3]),
        .I4(\uart_rdr_reg_n_0_[3] ),
        .O(reg_data_out[3]));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \axi_rdata[4]_i_1 
       (.I0(uart_cr[4]),
        .I1(uart_tdr[4]),
        .I2(axi_araddr[2]),
        .I3(axi_araddr[3]),
        .I4(\uart_rdr_reg_n_0_[4] ),
        .O(reg_data_out[4]));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \axi_rdata[5]_i_1 
       (.I0(uart_cr[5]),
        .I1(uart_tdr[5]),
        .I2(axi_araddr[2]),
        .I3(axi_araddr[3]),
        .I4(\uart_rdr_reg_n_0_[5] ),
        .O(reg_data_out[5]));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \axi_rdata[6]_i_1 
       (.I0(uart_cr[6]),
        .I1(uart_tdr[6]),
        .I2(axi_araddr[2]),
        .I3(axi_araddr[3]),
        .I4(\uart_rdr_reg_n_0_[6] ),
        .O(reg_data_out[6]));
  LUT5 #(
    .INIT(32'hAFC0A0C0)) 
    \axi_rdata[7]_i_1 
       (.I0(uart_cr[7]),
        .I1(uart_tdr[7]),
        .I2(axi_araddr[2]),
        .I3(axi_araddr[3]),
        .I4(\uart_rdr_reg_n_0_[7] ),
        .O(reg_data_out[7]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[8]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[8]),
        .O(reg_data_out[8]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[9]_i_1 
       (.I0(axi_araddr[3]),
        .I1(axi_araddr[2]),
        .I2(uart_cr[9]),
        .O(reg_data_out[9]));
  FDRE \axi_rdata_reg[0] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[0]),
        .Q(s00_axi_rdata[0]),
        .R(SR));
  FDRE \axi_rdata_reg[10] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[10]),
        .Q(s00_axi_rdata[10]),
        .R(SR));
  FDRE \axi_rdata_reg[11] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[11]),
        .Q(s00_axi_rdata[11]),
        .R(SR));
  FDRE \axi_rdata_reg[12] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[12]),
        .Q(s00_axi_rdata[12]),
        .R(SR));
  FDRE \axi_rdata_reg[13] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[13]),
        .Q(s00_axi_rdata[13]),
        .R(SR));
  FDRE \axi_rdata_reg[14] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[14]),
        .Q(s00_axi_rdata[14]),
        .R(SR));
  FDRE \axi_rdata_reg[15] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[15]),
        .Q(s00_axi_rdata[15]),
        .R(SR));
  FDRE \axi_rdata_reg[16] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[16]),
        .Q(s00_axi_rdata[16]),
        .R(SR));
  FDRE \axi_rdata_reg[17] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[17]),
        .Q(s00_axi_rdata[17]),
        .R(SR));
  FDRE \axi_rdata_reg[18] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[18]),
        .Q(s00_axi_rdata[18]),
        .R(SR));
  FDRE \axi_rdata_reg[19] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[19]),
        .Q(s00_axi_rdata[19]),
        .R(SR));
  FDRE \axi_rdata_reg[1] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[1]),
        .Q(s00_axi_rdata[1]),
        .R(SR));
  FDRE \axi_rdata_reg[20] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[20]),
        .Q(s00_axi_rdata[20]),
        .R(SR));
  FDRE \axi_rdata_reg[21] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[21]),
        .Q(s00_axi_rdata[21]),
        .R(SR));
  FDRE \axi_rdata_reg[22] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[22]),
        .Q(s00_axi_rdata[22]),
        .R(SR));
  FDRE \axi_rdata_reg[23] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[23]),
        .Q(s00_axi_rdata[23]),
        .R(SR));
  FDRE \axi_rdata_reg[24] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[24]),
        .Q(s00_axi_rdata[24]),
        .R(SR));
  FDRE \axi_rdata_reg[25] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[25]),
        .Q(s00_axi_rdata[25]),
        .R(SR));
  FDRE \axi_rdata_reg[26] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[26]),
        .Q(s00_axi_rdata[26]),
        .R(SR));
  FDRE \axi_rdata_reg[27] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[27]),
        .Q(s00_axi_rdata[27]),
        .R(SR));
  FDRE \axi_rdata_reg[28] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[28]),
        .Q(s00_axi_rdata[28]),
        .R(SR));
  FDRE \axi_rdata_reg[29] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[29]),
        .Q(s00_axi_rdata[29]),
        .R(SR));
  FDRE \axi_rdata_reg[2] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[2]),
        .Q(s00_axi_rdata[2]),
        .R(SR));
  FDRE \axi_rdata_reg[30] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[30]),
        .Q(s00_axi_rdata[30]),
        .R(SR));
  FDRE \axi_rdata_reg[31] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[31]),
        .Q(s00_axi_rdata[31]),
        .R(SR));
  FDRE \axi_rdata_reg[3] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[3]),
        .Q(s00_axi_rdata[3]),
        .R(SR));
  FDRE \axi_rdata_reg[4] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[4]),
        .Q(s00_axi_rdata[4]),
        .R(SR));
  FDRE \axi_rdata_reg[5] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[5]),
        .Q(s00_axi_rdata[5]),
        .R(SR));
  FDRE \axi_rdata_reg[6] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[6]),
        .Q(s00_axi_rdata[6]),
        .R(SR));
  FDRE \axi_rdata_reg[7] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[7]),
        .Q(s00_axi_rdata[7]),
        .R(SR));
  FDRE \axi_rdata_reg[8] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[8]),
        .Q(s00_axi_rdata[8]),
        .R(SR));
  FDRE \axi_rdata_reg[9] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[9]),
        .Q(s00_axi_rdata[9]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'h7444)) 
    axi_rvalid_i_1
       (.I0(s00_axi_rready),
        .I1(axi_rvalid_reg_0),
        .I2(s00_axi_arvalid),
        .I3(axi_arready_reg_0),
        .O(axi_rvalid_i_1_n_0));
  FDRE axi_rvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_rvalid_i_1_n_0),
        .Q(axi_rvalid_reg_0),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    axi_wready0
       (.I0(s00_axi_wvalid),
        .I1(s00_axi_awvalid),
        .I2(axi_wready_reg_0),
        .I3(aw_en_reg_n_0),
        .O(axi_wready0__0));
  FDRE axi_wready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_wready0__0),
        .Q(axi_wready_reg_0),
        .R(SR));
  LUT2 #(
    .INIT(4'h8)) 
    intr_INST_0
       (.I0(rx_ie),
        .I1(E),
        .O(intr));
  LUT6 #(
    .INIT(64'hE0E0E0E0E000E0E0)) 
    rx_flag_i_1
       (.I0(E),
        .I1(rx_flag),
        .I2(s00_axi_aresetn),
        .I3(axi_araddr[2]),
        .I4(axi_araddr[3]),
        .I5(rx_flag_i_2_n_0),
        .O(rx_flag_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hF7)) 
    rx_flag_i_2
       (.I0(axi_arready_reg_0),
        .I1(s00_axi_arvalid),
        .I2(axi_rvalid_reg_0),
        .O(rx_flag_i_2_n_0));
  FDRE rx_flag_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rx_flag_i_1_n_0),
        .Q(rx_flag),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tx_data_r[0]_i_1 
       (.I0(uart_tdr[0]),
        .I1(tx_start),
        .O(\uart_tdr_reg[7]_0 [0]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tx_data_r[1]_i_1 
       (.I0(uart_tdr[1]),
        .I1(tx_start),
        .O(\uart_tdr_reg[7]_0 [1]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tx_data_r[2]_i_1 
       (.I0(uart_tdr[2]),
        .I1(tx_start),
        .O(\uart_tdr_reg[7]_0 [2]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tx_data_r[3]_i_1 
       (.I0(uart_tdr[3]),
        .I1(tx_start),
        .O(\uart_tdr_reg[7]_0 [3]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tx_data_r[4]_i_1 
       (.I0(uart_tdr[4]),
        .I1(tx_start),
        .O(\uart_tdr_reg[7]_0 [4]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tx_data_r[5]_i_1 
       (.I0(uart_tdr[5]),
        .I1(tx_start),
        .O(\uart_tdr_reg[7]_0 [5]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tx_data_r[6]_i_1 
       (.I0(uart_tdr[6]),
        .I1(tx_start),
        .O(\uart_tdr_reg[7]_0 [6]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tx_data_r[7]_i_1 
       (.I0(uart_tdr[7]),
        .I1(tx_start),
        .O(\uart_tdr_reg[7]_0 [7]));
  LUT1 #(
    .INIT(2'h1)) 
    tx_r_i_2
       (.I0(s00_axi_aresetn),
        .O(SR));
  LUT6 #(
    .INIT(64'h4000000000000000)) 
    tx_start_r_i_1
       (.I0(p_0_in[1]),
        .I1(p_0_in[0]),
        .I2(s00_axi_awvalid),
        .I3(s00_axi_wvalid),
        .I4(axi_wready_reg_0),
        .I5(axi_awready_reg_0),
        .O(tx_start_r3_out));
  FDRE tx_start_r_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(tx_start_r3_out),
        .Q(tx_start),
        .R(SR));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \uart_cr[31]_i_1 
       (.I0(s00_axi_awvalid),
        .I1(s00_axi_wvalid),
        .I2(axi_wready_reg_0),
        .I3(axi_awready_reg_0),
        .I4(p_0_in[1]),
        .I5(p_0_in[0]),
        .O(uart_cr_0));
  FDRE \uart_cr_reg[0] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[0]),
        .Q(rx_ie),
        .R(SR));
  FDRE \uart_cr_reg[10] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[10]),
        .Q(uart_cr[10]),
        .R(SR));
  FDRE \uart_cr_reg[11] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[11]),
        .Q(uart_cr[11]),
        .R(SR));
  FDRE \uart_cr_reg[12] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[12]),
        .Q(uart_cr[12]),
        .R(SR));
  FDRE \uart_cr_reg[13] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[13]),
        .Q(uart_cr[13]),
        .R(SR));
  FDRE \uart_cr_reg[14] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[14]),
        .Q(uart_cr[14]),
        .R(SR));
  FDRE \uart_cr_reg[15] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[15]),
        .Q(uart_cr[15]),
        .R(SR));
  FDRE \uart_cr_reg[16] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[16]),
        .Q(uart_cr[16]),
        .R(SR));
  FDRE \uart_cr_reg[17] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[17]),
        .Q(uart_cr[17]),
        .R(SR));
  FDRE \uart_cr_reg[18] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[18]),
        .Q(uart_cr[18]),
        .R(SR));
  FDRE \uart_cr_reg[19] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[19]),
        .Q(uart_cr[19]),
        .R(SR));
  FDRE \uart_cr_reg[1] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[1]),
        .Q(uart_cr[1]),
        .R(SR));
  FDRE \uart_cr_reg[20] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[20]),
        .Q(uart_cr[20]),
        .R(SR));
  FDRE \uart_cr_reg[21] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[21]),
        .Q(uart_cr[21]),
        .R(SR));
  FDRE \uart_cr_reg[22] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[22]),
        .Q(uart_cr[22]),
        .R(SR));
  FDRE \uart_cr_reg[23] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[23]),
        .Q(uart_cr[23]),
        .R(SR));
  FDRE \uart_cr_reg[24] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[24]),
        .Q(uart_cr[24]),
        .R(SR));
  FDRE \uart_cr_reg[25] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[25]),
        .Q(uart_cr[25]),
        .R(SR));
  FDRE \uart_cr_reg[26] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[26]),
        .Q(uart_cr[26]),
        .R(SR));
  FDRE \uart_cr_reg[27] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[27]),
        .Q(uart_cr[27]),
        .R(SR));
  FDRE \uart_cr_reg[28] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[28]),
        .Q(uart_cr[28]),
        .R(SR));
  FDRE \uart_cr_reg[29] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[29]),
        .Q(uart_cr[29]),
        .R(SR));
  FDRE \uart_cr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[2]),
        .Q(uart_cr[2]),
        .R(SR));
  FDRE \uart_cr_reg[30] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[30]),
        .Q(uart_cr[30]),
        .R(SR));
  FDRE \uart_cr_reg[31] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[31]),
        .Q(uart_cr[31]),
        .R(SR));
  FDRE \uart_cr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[3]),
        .Q(uart_cr[3]),
        .R(SR));
  FDRE \uart_cr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[4]),
        .Q(uart_cr[4]),
        .R(SR));
  FDRE \uart_cr_reg[5] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[5]),
        .Q(uart_cr[5]),
        .R(SR));
  FDRE \uart_cr_reg[6] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[6]),
        .Q(uart_cr[6]),
        .R(SR));
  FDRE \uart_cr_reg[7] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[7]),
        .Q(uart_cr[7]),
        .R(SR));
  FDRE \uart_cr_reg[8] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[8]),
        .Q(uart_cr[8]),
        .R(SR));
  FDRE \uart_cr_reg[9] 
       (.C(s00_axi_aclk),
        .CE(uart_cr_0),
        .D(s00_axi_wdata[9]),
        .Q(uart_cr[9]),
        .R(SR));
  FDRE \uart_rdr_reg[0] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[0]),
        .Q(\uart_rdr_reg_n_0_[0] ),
        .R(SR));
  FDRE \uart_rdr_reg[1] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[1]),
        .Q(\uart_rdr_reg_n_0_[1] ),
        .R(SR));
  FDRE \uart_rdr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[2]),
        .Q(\uart_rdr_reg_n_0_[2] ),
        .R(SR));
  FDRE \uart_rdr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[3]),
        .Q(\uart_rdr_reg_n_0_[3] ),
        .R(SR));
  FDRE \uart_rdr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[4]),
        .Q(\uart_rdr_reg_n_0_[4] ),
        .R(SR));
  FDRE \uart_rdr_reg[5] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[5]),
        .Q(\uart_rdr_reg_n_0_[5] ),
        .R(SR));
  FDRE \uart_rdr_reg[6] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[6]),
        .Q(\uart_rdr_reg_n_0_[6] ),
        .R(SR));
  FDRE \uart_rdr_reg[7] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[7]),
        .Q(\uart_rdr_reg_n_0_[7] ),
        .R(SR));
  LUT6 #(
    .INIT(64'h4000000000000000)) 
    \uart_tdr[7]_i_1 
       (.I0(p_0_in[1]),
        .I1(p_0_in[0]),
        .I2(axi_awready_reg_0),
        .I3(axi_wready_reg_0),
        .I4(s00_axi_wvalid),
        .I5(s00_axi_awvalid),
        .O(p_1_out));
  FDRE \uart_tdr_reg[0] 
       (.C(s00_axi_aclk),
        .CE(p_1_out),
        .D(s00_axi_wdata[0]),
        .Q(uart_tdr[0]),
        .R(SR));
  FDRE \uart_tdr_reg[1] 
       (.C(s00_axi_aclk),
        .CE(p_1_out),
        .D(s00_axi_wdata[1]),
        .Q(uart_tdr[1]),
        .R(SR));
  FDRE \uart_tdr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(p_1_out),
        .D(s00_axi_wdata[2]),
        .Q(uart_tdr[2]),
        .R(SR));
  FDRE \uart_tdr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(p_1_out),
        .D(s00_axi_wdata[3]),
        .Q(uart_tdr[3]),
        .R(SR));
  FDRE \uart_tdr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(p_1_out),
        .D(s00_axi_wdata[4]),
        .Q(uart_tdr[4]),
        .R(SR));
  FDRE \uart_tdr_reg[5] 
       (.C(s00_axi_aclk),
        .CE(p_1_out),
        .D(s00_axi_wdata[5]),
        .Q(uart_tdr[5]),
        .R(SR));
  FDRE \uart_tdr_reg[6] 
       (.C(s00_axi_aclk),
        .CE(p_1_out),
        .D(s00_axi_wdata[6]),
        .Q(uart_tdr[6]),
        .R(SR));
  FDRE \uart_tdr_reg[7] 
       (.C(s00_axi_aclk),
        .CE(p_1_out),
        .D(s00_axi_wdata[7]),
        .Q(uart_tdr[7]),
        .R(SR));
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
