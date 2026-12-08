-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
-- Date        : Mon Nov 30 12:21:03 2026
-- Host        : DESKTOP-7CFQ9ND running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               d:/LeeSH/RTL/20261129_20261130_SPI_Master_Slave_miniproject_build/vivado/spi_master_mb/spi_master_mb.gen/sources_1/bd/design_1/ip/design_1_axi_spi_fnd_ip_0_0/design_1_axi_spi_fnd_ip_0_0_sim_netlist.vhdl
-- Design      : design_1_axi_spi_fnd_ip_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_axi_spi_fnd_ip_0_0_axi_spi_fnd_ip_v1_0_S00_AXI is
  port (
    axi_awready_reg_0 : out STD_LOGIC;
    s00_axi_aresetn_0 : out STD_LOGIC;
    axi_wready_reg_0 : out STD_LOGIC;
    axi_arready_reg_0 : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    w_start : out STD_LOGIC;
    s00_axi_rvalid : out STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 7 downto 0 );
    \spi_brr_reg[7]_0\ : out STD_LOGIC_VECTOR ( 7 downto 0 );
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    busy_r : in STD_LOGIC;
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_bready : in STD_LOGIC;
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    D : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_axi_spi_fnd_ip_0_0_axi_spi_fnd_ip_v1_0_S00_AXI : entity is "axi_spi_fnd_ip_v1_0_S00_AXI";
end design_1_axi_spi_fnd_ip_0_0_axi_spi_fnd_ip_v1_0_S00_AXI;

architecture STRUCTURE of design_1_axi_spi_fnd_ip_0_0_axi_spi_fnd_ip_v1_0_S00_AXI is
  signal \^q\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal aw_en_i_1_n_0 : STD_LOGIC;
  signal aw_en_reg_n_0 : STD_LOGIC;
  signal axi_araddr : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \axi_araddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_araddr[3]_i_1_n_0\ : STD_LOGIC;
  signal axi_arready0 : STD_LOGIC;
  signal \^axi_arready_reg_0\ : STD_LOGIC;
  signal \axi_awaddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_awaddr[3]_i_1_n_0\ : STD_LOGIC;
  signal axi_awready0 : STD_LOGIC;
  signal \^axi_awready_reg_0\ : STD_LOGIC;
  signal axi_bvalid_i_1_n_0 : STD_LOGIC;
  signal axi_rvalid_i_1_n_0 : STD_LOGIC;
  signal axi_wready0 : STD_LOGIC;
  signal \^axi_wready_reg_0\ : STD_LOGIC;
  signal busy_reg : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal p_1_in : STD_LOGIC_VECTOR ( 31 downto 7 );
  signal reg_data_out : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \^s00_axi_aresetn_0\ : STD_LOGIC;
  signal \^s00_axi_bvalid\ : STD_LOGIC;
  signal \^s00_axi_rvalid\ : STD_LOGIC;
  signal \slv_reg_rden__0\ : STD_LOGIC;
  signal \slv_reg_wren__0\ : STD_LOGIC;
  signal spi_brr : STD_LOGIC_VECTOR ( 31 downto 8 );
  signal \spi_brr[15]_i_1_n_0\ : STD_LOGIC;
  signal \spi_brr[23]_i_1_n_0\ : STD_LOGIC;
  signal \spi_brr[31]_i_1_n_0\ : STD_LOGIC;
  signal \spi_brr[7]_i_1_n_0\ : STD_LOGIC;
  signal \^spi_brr_reg[7]_0\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \spi_rdr_reg_n_0_[0]\ : STD_LOGIC;
  signal \spi_rdr_reg_n_0_[1]\ : STD_LOGIC;
  signal \spi_rdr_reg_n_0_[2]\ : STD_LOGIC;
  signal \spi_rdr_reg_n_0_[3]\ : STD_LOGIC;
  signal \spi_rdr_reg_n_0_[4]\ : STD_LOGIC;
  signal \spi_rdr_reg_n_0_[5]\ : STD_LOGIC;
  signal \spi_rdr_reg_n_0_[6]\ : STD_LOGIC;
  signal \spi_rdr_reg_n_0_[7]\ : STD_LOGIC;
  signal spi_sr : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \spi_sr[1]_i_1_n_0\ : STD_LOGIC;
  signal spi_start_reg_i_1_n_0 : STD_LOGIC;
  signal spi_tdr : STD_LOGIC_VECTOR ( 31 downto 8 );
  signal \^w_start\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of axi_arready_i_1 : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of axi_rvalid_i_1 : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of axi_wready_i_1 : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \spi_brr[31]_i_2\ : label is "soft_lutpair9";
begin
  Q(7 downto 0) <= \^q\(7 downto 0);
  axi_arready_reg_0 <= \^axi_arready_reg_0\;
  axi_awready_reg_0 <= \^axi_awready_reg_0\;
  axi_wready_reg_0 <= \^axi_wready_reg_0\;
  s00_axi_aresetn_0 <= \^s00_axi_aresetn_0\;
  s00_axi_bvalid <= \^s00_axi_bvalid\;
  s00_axi_rvalid <= \^s00_axi_rvalid\;
  \spi_brr_reg[7]_0\(7 downto 0) <= \^spi_brr_reg[7]_0\(7 downto 0);
  w_start <= \^w_start\;
aw_en_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F7FFC4CCC4CCC4CC"
    )
        port map (
      I0 => s00_axi_awvalid,
      I1 => aw_en_reg_n_0,
      I2 => \^axi_awready_reg_0\,
      I3 => s00_axi_wvalid,
      I4 => s00_axi_bready,
      I5 => \^s00_axi_bvalid\,
      O => aw_en_i_1_n_0
    );
aw_en_reg: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => aw_en_i_1_n_0,
      Q => aw_en_reg_n_0,
      S => \^s00_axi_aresetn_0\
    );
\axi_araddr[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => s00_axi_araddr(0),
      I1 => s00_axi_arvalid,
      I2 => \^axi_arready_reg_0\,
      I3 => axi_araddr(2),
      O => \axi_araddr[2]_i_1_n_0\
    );
\axi_araddr[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => s00_axi_araddr(1),
      I1 => s00_axi_arvalid,
      I2 => \^axi_arready_reg_0\,
      I3 => axi_araddr(3),
      O => \axi_araddr[3]_i_1_n_0\
    );
\axi_araddr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[2]_i_1_n_0\,
      Q => axi_araddr(2),
      R => \^s00_axi_aresetn_0\
    );
\axi_araddr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[3]_i_1_n_0\,
      Q => axi_araddr(3),
      R => \^s00_axi_aresetn_0\
    );
axi_arready_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => s00_axi_arvalid,
      I1 => \^axi_arready_reg_0\,
      O => axi_arready0
    );
axi_arready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_arready0,
      Q => \^axi_arready_reg_0\,
      R => \^s00_axi_aresetn_0\
    );
\axi_awaddr[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBFFFFFF08000000"
    )
        port map (
      I0 => s00_axi_awaddr(0),
      I1 => s00_axi_wvalid,
      I2 => \^axi_awready_reg_0\,
      I3 => aw_en_reg_n_0,
      I4 => s00_axi_awvalid,
      I5 => p_0_in(0),
      O => \axi_awaddr[2]_i_1_n_0\
    );
\axi_awaddr[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBFFFFFF08000000"
    )
        port map (
      I0 => s00_axi_awaddr(1),
      I1 => s00_axi_wvalid,
      I2 => \^axi_awready_reg_0\,
      I3 => aw_en_reg_n_0,
      I4 => s00_axi_awvalid,
      I5 => p_0_in(1),
      O => \axi_awaddr[3]_i_1_n_0\
    );
\axi_awaddr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[2]_i_1_n_0\,
      Q => p_0_in(0),
      R => \^s00_axi_aresetn_0\
    );
\axi_awaddr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[3]_i_1_n_0\,
      Q => p_0_in(1),
      R => \^s00_axi_aresetn_0\
    );
axi_awready_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => s00_axi_wvalid,
      I1 => \^axi_awready_reg_0\,
      I2 => aw_en_reg_n_0,
      I3 => s00_axi_awvalid,
      O => axi_awready0
    );
axi_awready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_awready0,
      Q => \^axi_awready_reg_0\,
      R => \^s00_axi_aresetn_0\
    );
axi_bvalid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FFFF80008000"
    )
        port map (
      I0 => s00_axi_awvalid,
      I1 => s00_axi_wvalid,
      I2 => \^axi_awready_reg_0\,
      I3 => \^axi_wready_reg_0\,
      I4 => s00_axi_bready,
      I5 => \^s00_axi_bvalid\,
      O => axi_bvalid_i_1_n_0
    );
axi_bvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_bvalid_i_1_n_0,
      Q => \^s00_axi_bvalid\,
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => \^q\(0),
      I1 => spi_sr(0),
      I2 => \^spi_brr_reg[7]_0\(0),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => \spi_rdr_reg_n_0_[0]\,
      O => reg_data_out(0)
    );
\axi_rdata[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(10),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(10),
      O => reg_data_out(10)
    );
\axi_rdata[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(11),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(11),
      O => reg_data_out(11)
    );
\axi_rdata[12]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(12),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(12),
      O => reg_data_out(12)
    );
\axi_rdata[13]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(13),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(13),
      O => reg_data_out(13)
    );
\axi_rdata[14]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(14),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(14),
      O => reg_data_out(14)
    );
\axi_rdata[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(15),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(15),
      O => reg_data_out(15)
    );
\axi_rdata[16]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(16),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(16),
      O => reg_data_out(16)
    );
\axi_rdata[17]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(17),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(17),
      O => reg_data_out(17)
    );
\axi_rdata[18]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(18),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(18),
      O => reg_data_out(18)
    );
\axi_rdata[19]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(19),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(19),
      O => reg_data_out(19)
    );
\axi_rdata[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => \^q\(1),
      I1 => spi_sr(1),
      I2 => \^spi_brr_reg[7]_0\(1),
      I3 => axi_araddr(3),
      I4 => axi_araddr(2),
      I5 => \spi_rdr_reg_n_0_[1]\,
      O => reg_data_out(1)
    );
\axi_rdata[20]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(20),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(20),
      O => reg_data_out(20)
    );
\axi_rdata[21]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(21),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(21),
      O => reg_data_out(21)
    );
\axi_rdata[22]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(22),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(22),
      O => reg_data_out(22)
    );
\axi_rdata[23]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(23),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(23),
      O => reg_data_out(23)
    );
\axi_rdata[24]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(24),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(24),
      O => reg_data_out(24)
    );
\axi_rdata[25]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(25),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(25),
      O => reg_data_out(25)
    );
\axi_rdata[26]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(26),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(26),
      O => reg_data_out(26)
    );
\axi_rdata[27]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(27),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(27),
      O => reg_data_out(27)
    );
\axi_rdata[28]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(28),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(28),
      O => reg_data_out(28)
    );
\axi_rdata[29]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(29),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(29),
      O => reg_data_out(29)
    );
\axi_rdata[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CAF0CA00"
    )
        port map (
      I0 => \^q\(2),
      I1 => \^spi_brr_reg[7]_0\(2),
      I2 => axi_araddr(3),
      I3 => axi_araddr(2),
      I4 => \spi_rdr_reg_n_0_[2]\,
      O => reg_data_out(2)
    );
\axi_rdata[30]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(30),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(30),
      O => reg_data_out(30)
    );
\axi_rdata[31]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(31),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(31),
      O => reg_data_out(31)
    );
\axi_rdata[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CAF0CA00"
    )
        port map (
      I0 => \^q\(3),
      I1 => \^spi_brr_reg[7]_0\(3),
      I2 => axi_araddr(3),
      I3 => axi_araddr(2),
      I4 => \spi_rdr_reg_n_0_[3]\,
      O => reg_data_out(3)
    );
\axi_rdata[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CAF0CA00"
    )
        port map (
      I0 => \^q\(4),
      I1 => \^spi_brr_reg[7]_0\(4),
      I2 => axi_araddr(3),
      I3 => axi_araddr(2),
      I4 => \spi_rdr_reg_n_0_[4]\,
      O => reg_data_out(4)
    );
\axi_rdata[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CAF0CA00"
    )
        port map (
      I0 => \^q\(5),
      I1 => \^spi_brr_reg[7]_0\(5),
      I2 => axi_araddr(3),
      I3 => axi_araddr(2),
      I4 => \spi_rdr_reg_n_0_[5]\,
      O => reg_data_out(5)
    );
\axi_rdata[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CAF0CA00"
    )
        port map (
      I0 => \^q\(6),
      I1 => \^spi_brr_reg[7]_0\(6),
      I2 => axi_araddr(3),
      I3 => axi_araddr(2),
      I4 => \spi_rdr_reg_n_0_[6]\,
      O => reg_data_out(6)
    );
\axi_rdata[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CAF0CA00"
    )
        port map (
      I0 => \^q\(7),
      I1 => \^spi_brr_reg[7]_0\(7),
      I2 => axi_araddr(3),
      I3 => axi_araddr(2),
      I4 => \spi_rdr_reg_n_0_[7]\,
      O => reg_data_out(7)
    );
\axi_rdata[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(8),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(8),
      O => reg_data_out(8)
    );
\axi_rdata[9]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"C808"
    )
        port map (
      I0 => spi_tdr(9),
      I1 => axi_araddr(2),
      I2 => axi_araddr(3),
      I3 => spi_brr(9),
      O => reg_data_out(9)
    );
\axi_rdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(0),
      Q => s00_axi_rdata(0),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(10),
      Q => s00_axi_rdata(10),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(11),
      Q => s00_axi_rdata(11),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(12),
      Q => s00_axi_rdata(12),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(13),
      Q => s00_axi_rdata(13),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(14),
      Q => s00_axi_rdata(14),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(15),
      Q => s00_axi_rdata(15),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(16),
      Q => s00_axi_rdata(16),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(17),
      Q => s00_axi_rdata(17),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(18),
      Q => s00_axi_rdata(18),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(19),
      Q => s00_axi_rdata(19),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(1),
      Q => s00_axi_rdata(1),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(20),
      Q => s00_axi_rdata(20),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(21),
      Q => s00_axi_rdata(21),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(22),
      Q => s00_axi_rdata(22),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(23),
      Q => s00_axi_rdata(23),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(24),
      Q => s00_axi_rdata(24),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(25),
      Q => s00_axi_rdata(25),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(26),
      Q => s00_axi_rdata(26),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(27),
      Q => s00_axi_rdata(27),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(28),
      Q => s00_axi_rdata(28),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(29),
      Q => s00_axi_rdata(29),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(2),
      Q => s00_axi_rdata(2),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(30),
      Q => s00_axi_rdata(30),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(31),
      Q => s00_axi_rdata(31),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(3),
      Q => s00_axi_rdata(3),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(4),
      Q => s00_axi_rdata(4),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(5),
      Q => s00_axi_rdata(5),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(6),
      Q => s00_axi_rdata(6),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(7),
      Q => s00_axi_rdata(7),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(8),
      Q => s00_axi_rdata(8),
      R => \^s00_axi_aresetn_0\
    );
\axi_rdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg_rden__0\,
      D => reg_data_out(9),
      Q => s00_axi_rdata(9),
      R => \^s00_axi_aresetn_0\
    );
axi_rvalid_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08F8"
    )
        port map (
      I0 => \^axi_arready_reg_0\,
      I1 => s00_axi_arvalid,
      I2 => \^s00_axi_rvalid\,
      I3 => s00_axi_rready,
      O => axi_rvalid_i_1_n_0
    );
axi_rvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_rvalid_i_1_n_0,
      Q => \^s00_axi_rvalid\,
      R => \^s00_axi_aresetn_0\
    );
axi_wready_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => s00_axi_awvalid,
      I1 => s00_axi_wvalid,
      I2 => \^axi_wready_reg_0\,
      I3 => aw_en_reg_n_0,
      O => axi_wready0
    );
axi_wready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_wready0,
      Q => \^axi_wready_reg_0\,
      R => \^s00_axi_aresetn_0\
    );
busy_reg_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => busy_r,
      Q => busy_reg,
      R => \^s00_axi_aresetn_0\
    );
sclk_r_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s00_axi_aresetn,
      O => \^s00_axi_aresetn_0\
    );
slv_reg_rden: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => s00_axi_arvalid,
      I1 => \^s00_axi_rvalid\,
      I2 => \^axi_arready_reg_0\,
      O => \slv_reg_rden__0\
    );
\spi_brr[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \slv_reg_wren__0\,
      I1 => s00_axi_wstrb(1),
      I2 => p_0_in(0),
      I3 => p_0_in(1),
      O => \spi_brr[15]_i_1_n_0\
    );
\spi_brr[23]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \slv_reg_wren__0\,
      I1 => s00_axi_wstrb(2),
      I2 => p_0_in(0),
      I3 => p_0_in(1),
      O => \spi_brr[23]_i_1_n_0\
    );
\spi_brr[31]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \slv_reg_wren__0\,
      I1 => s00_axi_wstrb(3),
      I2 => p_0_in(0),
      I3 => p_0_in(1),
      O => \spi_brr[31]_i_1_n_0\
    );
\spi_brr[31]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \^axi_wready_reg_0\,
      I1 => \^axi_awready_reg_0\,
      I2 => s00_axi_awvalid,
      I3 => s00_axi_wvalid,
      O => \slv_reg_wren__0\
    );
\spi_brr[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \slv_reg_wren__0\,
      I1 => s00_axi_wstrb(0),
      I2 => p_0_in(0),
      I3 => p_0_in(1),
      O => \spi_brr[7]_i_1_n_0\
    );
\spi_brr_reg[0]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[7]_i_1_n_0\,
      D => s00_axi_wdata(0),
      Q => \^spi_brr_reg[7]_0\(0),
      S => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[15]_i_1_n_0\,
      D => s00_axi_wdata(10),
      Q => spi_brr(10),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[15]_i_1_n_0\,
      D => s00_axi_wdata(11),
      Q => spi_brr(11),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[15]_i_1_n_0\,
      D => s00_axi_wdata(12),
      Q => spi_brr(12),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[15]_i_1_n_0\,
      D => s00_axi_wdata(13),
      Q => spi_brr(13),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[15]_i_1_n_0\,
      D => s00_axi_wdata(14),
      Q => spi_brr(14),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[15]_i_1_n_0\,
      D => s00_axi_wdata(15),
      Q => spi_brr(15),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[23]_i_1_n_0\,
      D => s00_axi_wdata(16),
      Q => spi_brr(16),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[23]_i_1_n_0\,
      D => s00_axi_wdata(17),
      Q => spi_brr(17),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[23]_i_1_n_0\,
      D => s00_axi_wdata(18),
      Q => spi_brr(18),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[23]_i_1_n_0\,
      D => s00_axi_wdata(19),
      Q => spi_brr(19),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[7]_i_1_n_0\,
      D => s00_axi_wdata(1),
      Q => \^spi_brr_reg[7]_0\(1),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[23]_i_1_n_0\,
      D => s00_axi_wdata(20),
      Q => spi_brr(20),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[23]_i_1_n_0\,
      D => s00_axi_wdata(21),
      Q => spi_brr(21),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[23]_i_1_n_0\,
      D => s00_axi_wdata(22),
      Q => spi_brr(22),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[23]_i_1_n_0\,
      D => s00_axi_wdata(23),
      Q => spi_brr(23),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[31]_i_1_n_0\,
      D => s00_axi_wdata(24),
      Q => spi_brr(24),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[31]_i_1_n_0\,
      D => s00_axi_wdata(25),
      Q => spi_brr(25),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[31]_i_1_n_0\,
      D => s00_axi_wdata(26),
      Q => spi_brr(26),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[31]_i_1_n_0\,
      D => s00_axi_wdata(27),
      Q => spi_brr(27),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[31]_i_1_n_0\,
      D => s00_axi_wdata(28),
      Q => spi_brr(28),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[31]_i_1_n_0\,
      D => s00_axi_wdata(29),
      Q => spi_brr(29),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[7]_i_1_n_0\,
      D => s00_axi_wdata(2),
      Q => \^spi_brr_reg[7]_0\(2),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[31]_i_1_n_0\,
      D => s00_axi_wdata(30),
      Q => spi_brr(30),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[31]_i_1_n_0\,
      D => s00_axi_wdata(31),
      Q => spi_brr(31),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[7]_i_1_n_0\,
      D => s00_axi_wdata(3),
      Q => \^spi_brr_reg[7]_0\(3),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[4]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[7]_i_1_n_0\,
      D => s00_axi_wdata(4),
      Q => \^spi_brr_reg[7]_0\(4),
      S => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[5]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[7]_i_1_n_0\,
      D => s00_axi_wdata(5),
      Q => \^spi_brr_reg[7]_0\(5),
      S => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[7]_i_1_n_0\,
      D => s00_axi_wdata(6),
      Q => \^spi_brr_reg[7]_0\(6),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[7]_i_1_n_0\,
      D => s00_axi_wdata(7),
      Q => \^spi_brr_reg[7]_0\(7),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[15]_i_1_n_0\,
      D => s00_axi_wdata(8),
      Q => spi_brr(8),
      R => \^s00_axi_aresetn_0\
    );
\spi_brr_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \spi_brr[15]_i_1_n_0\,
      D => s00_axi_wdata(9),
      Q => spi_brr(9),
      R => \^s00_axi_aresetn_0\
    );
\spi_rdr_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(0),
      Q => \spi_rdr_reg_n_0_[0]\,
      R => \^s00_axi_aresetn_0\
    );
\spi_rdr_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(1),
      Q => \spi_rdr_reg_n_0_[1]\,
      R => \^s00_axi_aresetn_0\
    );
\spi_rdr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(2),
      Q => \spi_rdr_reg_n_0_[2]\,
      R => \^s00_axi_aresetn_0\
    );
\spi_rdr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(3),
      Q => \spi_rdr_reg_n_0_[3]\,
      R => \^s00_axi_aresetn_0\
    );
\spi_rdr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(4),
      Q => \spi_rdr_reg_n_0_[4]\,
      R => \^s00_axi_aresetn_0\
    );
\spi_rdr_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(5),
      Q => \spi_rdr_reg_n_0_[5]\,
      R => \^s00_axi_aresetn_0\
    );
\spi_rdr_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(6),
      Q => \spi_rdr_reg_n_0_[6]\,
      R => \^s00_axi_aresetn_0\
    );
\spi_rdr_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(7),
      Q => \spi_rdr_reg_n_0_[7]\,
      R => \^s00_axi_aresetn_0\
    );
\spi_sr[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => E(0),
      I1 => \^w_start\,
      I2 => spi_sr(1),
      O => \spi_sr[1]_i_1_n_0\
    );
\spi_sr_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => busy_reg,
      Q => spi_sr(0),
      R => \^s00_axi_aresetn_0\
    );
\spi_sr_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \spi_sr[1]_i_1_n_0\,
      Q => spi_sr(1),
      R => \^s00_axi_aresetn_0\
    );
spi_start_reg_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4000"
    )
        port map (
      I0 => p_0_in(1),
      I1 => p_0_in(0),
      I2 => \slv_reg_wren__0\,
      I3 => s00_axi_aresetn,
      O => spi_start_reg_i_1_n_0
    );
spi_start_reg_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => spi_start_reg_i_1_n_0,
      Q => \^w_start\,
      R => '0'
    );
\spi_tdr[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \slv_reg_wren__0\,
      I1 => p_0_in(1),
      I2 => s00_axi_wstrb(1),
      I3 => p_0_in(0),
      O => p_1_in(15)
    );
\spi_tdr[23]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \slv_reg_wren__0\,
      I1 => p_0_in(1),
      I2 => s00_axi_wstrb(2),
      I3 => p_0_in(0),
      O => p_1_in(23)
    );
\spi_tdr[31]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \slv_reg_wren__0\,
      I1 => p_0_in(1),
      I2 => s00_axi_wstrb(3),
      I3 => p_0_in(0),
      O => p_1_in(31)
    );
\spi_tdr[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2000"
    )
        port map (
      I0 => \slv_reg_wren__0\,
      I1 => p_0_in(1),
      I2 => s00_axi_wstrb(0),
      I3 => p_0_in(0),
      O => p_1_in(7)
    );
\spi_tdr_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(0),
      Q => \^q\(0),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(10),
      Q => spi_tdr(10),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(11),
      Q => spi_tdr(11),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(12),
      Q => spi_tdr(12),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(13),
      Q => spi_tdr(13),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(14),
      Q => spi_tdr(14),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(15),
      Q => spi_tdr(15),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(16),
      Q => spi_tdr(16),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(17),
      Q => spi_tdr(17),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(18),
      Q => spi_tdr(18),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(19),
      Q => spi_tdr(19),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(1),
      Q => \^q\(1),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(20),
      Q => spi_tdr(20),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(21),
      Q => spi_tdr(21),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(22),
      Q => spi_tdr(22),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(23),
      Q => spi_tdr(23),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(24),
      Q => spi_tdr(24),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(25),
      Q => spi_tdr(25),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(26),
      Q => spi_tdr(26),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(27),
      Q => spi_tdr(27),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(28),
      Q => spi_tdr(28),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(29),
      Q => spi_tdr(29),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(2),
      Q => \^q\(2),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(30),
      Q => spi_tdr(30),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(31),
      Q => spi_tdr(31),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(3),
      Q => \^q\(3),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(4),
      Q => \^q\(4),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(5),
      Q => \^q\(5),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(6),
      Q => \^q\(6),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(7),
      Q => \^q\(7),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(8),
      Q => spi_tdr(8),
      R => \^s00_axi_aresetn_0\
    );
\spi_tdr_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(9),
      Q => spi_tdr(9),
      R => \^s00_axi_aresetn_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_axi_spi_fnd_ip_0_0_spi_master is
  port (
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    busy_r : out STD_LOGIC;
    sclk : out STD_LOGIC;
    mosi : out STD_LOGIC;
    ss_n : out STD_LOGIC;
    \rx_data_r_reg[7]_0\ : out STD_LOGIC_VECTOR ( 7 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    sclk_r_reg_0 : in STD_LOGIC;
    w_start : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 7 downto 0 );
    miso : in STD_LOGIC;
    \clk_div_r_reg[7]_0\ : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_axi_spi_fnd_ip_0_0_spi_master : entity is "spi_master";
end design_1_axi_spi_fnd_ip_0_0_spi_master;

architecture STRUCTURE of design_1_axi_spi_fnd_ip_0_0_spi_master is
  signal \^e\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \FSM_sequential_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \bit_cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \bit_cnt[1]_i_1_n_0\ : STD_LOGIC;
  signal \bit_cnt[2]_i_1_n_0\ : STD_LOGIC;
  signal \bit_cnt[2]_i_2_n_0\ : STD_LOGIC;
  signal \bit_cnt[2]_i_3_n_0\ : STD_LOGIC;
  signal \bit_cnt_reg_n_0_[0]\ : STD_LOGIC;
  signal \bit_cnt_reg_n_0_[1]\ : STD_LOGIC;
  signal \bit_cnt_reg_n_0_[2]\ : STD_LOGIC;
  signal \^busy_r\ : STD_LOGIC;
  signal busy_r_i_1_n_0 : STD_LOGIC;
  signal clk_div_r : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal clk_div_r_1 : STD_LOGIC;
  signal done_r : STD_LOGIC;
  signal done_r_i_1_n_0 : STD_LOGIC;
  signal half_tick : STD_LOGIC;
  signal half_tick_cnt : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \half_tick_cnt[3]_i_2_n_0\ : STD_LOGIC;
  signal \half_tick_cnt[4]_i_2_n_0\ : STD_LOGIC;
  signal \half_tick_cnt[5]_i_2_n_0\ : STD_LOGIC;
  signal \half_tick_cnt[7]_i_2_n_0\ : STD_LOGIC;
  signal \half_tick_cnt[7]_i_3_n_0\ : STD_LOGIC;
  signal \half_tick_cnt[7]_i_4_n_0\ : STD_LOGIC;
  signal \half_tick_cnt[7]_i_5_n_0\ : STD_LOGIC;
  signal \half_tick_cnt_reg_n_0_[0]\ : STD_LOGIC;
  signal \half_tick_cnt_reg_n_0_[1]\ : STD_LOGIC;
  signal \half_tick_cnt_reg_n_0_[2]\ : STD_LOGIC;
  signal \half_tick_cnt_reg_n_0_[3]\ : STD_LOGIC;
  signal \half_tick_cnt_reg_n_0_[4]\ : STD_LOGIC;
  signal \half_tick_cnt_reg_n_0_[5]\ : STD_LOGIC;
  signal \half_tick_cnt_reg_n_0_[6]\ : STD_LOGIC;
  signal \half_tick_cnt_reg_n_0_[7]\ : STD_LOGIC;
  signal half_tick_reg_n_0 : STD_LOGIC;
  signal in12 : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal \^mosi\ : STD_LOGIC;
  signal mosi_r_i_1_n_0 : STD_LOGIC;
  signal mosi_r_i_2_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal \rx_data_r[7]_i_1_n_0\ : STD_LOGIC;
  signal rx_shift_reg : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal rx_shift_reg_0 : STD_LOGIC;
  signal \^sclk\ : STD_LOGIC;
  signal sclk_r_i_1_n_0 : STD_LOGIC;
  signal \^ss_n\ : STD_LOGIC;
  signal ss_r_i_1_n_0 : STD_LOGIC;
  signal \state__0\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \state__1\ : STD_LOGIC;
  signal step_i_1_n_0 : STD_LOGIC;
  signal step_reg_n_0 : STD_LOGIC;
  signal tx_shift_reg : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \tx_shift_reg[7]_i_1_n_0\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[0]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_2\ : label is "soft_lutpair0";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "START:01,DATA:10,IDLE:00,STOP:11";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "START:01,DATA:10,IDLE:00,STOP:11";
  attribute SOFT_HLUTNM of \bit_cnt[0]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \bit_cnt[1]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \bit_cnt[2]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \bit_cnt[2]_i_3\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of done_r_i_1 : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \half_tick_cnt[0]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \half_tick_cnt[1]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \half_tick_cnt[4]_i_2\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \half_tick_cnt[5]_i_2\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \half_tick_cnt[6]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of half_tick_i_1 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of mosi_r_i_2 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of sclk_r_i_1 : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \tx_shift_reg[0]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \tx_shift_reg[1]_i_1\ : label is "soft_lutpair6";
begin
  E(0) <= \^e\(0);
  busy_r <= \^busy_r\;
  mosi <= \^mosi\;
  sclk <= \^sclk\;
  ss_n <= \^ss_n\;
\FSM_sequential_state[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"22300030"
    )
        port map (
      I0 => half_tick_reg_n_0,
      I1 => \state__0\(0),
      I2 => w_start,
      I3 => done_r,
      I4 => \state__1\,
      O => \FSM_sequential_state[0]_i_1_n_0\
    );
\FSM_sequential_state[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2C3C"
    )
        port map (
      I0 => half_tick_reg_n_0,
      I1 => \state__0\(0),
      I2 => done_r,
      I3 => \state__1\,
      O => \FSM_sequential_state[1]_i_1_n_0\
    );
\FSM_sequential_state[1]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => half_tick_reg_n_0,
      I1 => \bit_cnt_reg_n_0_[1]\,
      I2 => \bit_cnt_reg_n_0_[0]\,
      I3 => \bit_cnt_reg_n_0_[2]\,
      I4 => step_reg_n_0,
      O => \state__1\
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sclk_r_reg_0,
      D => \FSM_sequential_state[0]_i_1_n_0\,
      Q => \state__0\(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sclk_r_reg_0,
      D => \FSM_sequential_state[1]_i_1_n_0\,
      Q => done_r
    );
\bit_cnt[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"38"
    )
        port map (
      I0 => done_r,
      I1 => \bit_cnt[2]_i_2_n_0\,
      I2 => \bit_cnt_reg_n_0_[0]\,
      O => \bit_cnt[0]_i_1_n_0\
    );
\bit_cnt[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F80"
    )
        port map (
      I0 => done_r,
      I1 => \bit_cnt_reg_n_0_[0]\,
      I2 => \bit_cnt[2]_i_2_n_0\,
      I3 => \bit_cnt_reg_n_0_[1]\,
      O => \bit_cnt[1]_i_1_n_0\
    );
\bit_cnt[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2AFF8000"
    )
        port map (
      I0 => done_r,
      I1 => \bit_cnt_reg_n_0_[1]\,
      I2 => \bit_cnt_reg_n_0_[0]\,
      I3 => \bit_cnt[2]_i_2_n_0\,
      I4 => \bit_cnt_reg_n_0_[2]\,
      O => \bit_cnt[2]_i_1_n_0\
    );
\bit_cnt[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000022E22222"
    )
        port map (
      I0 => w_start,
      I1 => done_r,
      I2 => step_reg_n_0,
      I3 => \bit_cnt[2]_i_3_n_0\,
      I4 => half_tick_reg_n_0,
      I5 => \state__0\(0),
      O => \bit_cnt[2]_i_2_n_0\
    );
\bit_cnt[2]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[1]\,
      I1 => \bit_cnt_reg_n_0_[0]\,
      I2 => \bit_cnt_reg_n_0_[2]\,
      O => \bit_cnt[2]_i_3_n_0\
    );
\bit_cnt_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sclk_r_reg_0,
      D => \bit_cnt[0]_i_1_n_0\,
      Q => \bit_cnt_reg_n_0_[0]\
    );
\bit_cnt_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sclk_r_reg_0,
      D => \bit_cnt[1]_i_1_n_0\,
      Q => \bit_cnt_reg_n_0_[1]\
    );
\bit_cnt_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sclk_r_reg_0,
      D => \bit_cnt[2]_i_1_n_0\,
      Q => \bit_cnt_reg_n_0_[2]\
    );
busy_r_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3E02"
    )
        port map (
      I0 => w_start,
      I1 => done_r,
      I2 => \state__0\(0),
      I3 => \^busy_r\,
      O => busy_r_i_1_n_0
    );
busy_r_reg: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sclk_r_reg_0,
      D => busy_r_i_1_n_0,
      Q => \^busy_r\
    );
\clk_div_r[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => w_start,
      I1 => \state__0\(0),
      I2 => done_r,
      O => clk_div_r_1
    );
\clk_div_r_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_r_1,
      CLR => sclk_r_reg_0,
      D => \clk_div_r_reg[7]_0\(0),
      Q => clk_div_r(0)
    );
\clk_div_r_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_r_1,
      CLR => sclk_r_reg_0,
      D => \clk_div_r_reg[7]_0\(1),
      Q => clk_div_r(1)
    );
\clk_div_r_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_r_1,
      CLR => sclk_r_reg_0,
      D => \clk_div_r_reg[7]_0\(2),
      Q => clk_div_r(2)
    );
\clk_div_r_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_r_1,
      CLR => sclk_r_reg_0,
      D => \clk_div_r_reg[7]_0\(3),
      Q => clk_div_r(3)
    );
\clk_div_r_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_r_1,
      CLR => sclk_r_reg_0,
      D => \clk_div_r_reg[7]_0\(4),
      Q => clk_div_r(4)
    );
\clk_div_r_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_r_1,
      CLR => sclk_r_reg_0,
      D => \clk_div_r_reg[7]_0\(5),
      Q => clk_div_r(5)
    );
\clk_div_r_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_r_1,
      CLR => sclk_r_reg_0,
      D => \clk_div_r_reg[7]_0\(6),
      Q => clk_div_r(6)
    );
\clk_div_r_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => clk_div_r_1,
      CLR => sclk_r_reg_0,
      D => \clk_div_r_reg[7]_0\(7),
      Q => clk_div_r(7)
    );
done_r_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => done_r,
      I1 => \state__0\(0),
      I2 => \^e\(0),
      O => done_r_i_1_n_0
    );
done_r_reg: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sclk_r_reg_0,
      D => done_r_i_1_n_0,
      Q => \^e\(0)
    );
\half_tick_cnt[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0100"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \half_tick_cnt_reg_n_0_[0]\,
      I2 => \half_tick_cnt[7]_i_3_n_0\,
      I3 => done_r,
      O => half_tick_cnt(0)
    );
\half_tick_cnt[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00140000"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \half_tick_cnt_reg_n_0_[1]\,
      I2 => \half_tick_cnt_reg_n_0_[0]\,
      I3 => \half_tick_cnt[7]_i_3_n_0\,
      I4 => done_r,
      O => half_tick_cnt(1)
    );
\half_tick_cnt[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000144400000000"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \half_tick_cnt_reg_n_0_[2]\,
      I2 => \half_tick_cnt_reg_n_0_[1]\,
      I3 => \half_tick_cnt_reg_n_0_[0]\,
      I4 => \half_tick_cnt[7]_i_3_n_0\,
      I5 => done_r,
      O => half_tick_cnt(2)
    );
\half_tick_cnt[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00140000"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \half_tick_cnt_reg_n_0_[3]\,
      I2 => \half_tick_cnt[3]_i_2_n_0\,
      I3 => \half_tick_cnt[7]_i_3_n_0\,
      I4 => done_r,
      O => half_tick_cnt(3)
    );
\half_tick_cnt[3]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \half_tick_cnt_reg_n_0_[2]\,
      I1 => \half_tick_cnt_reg_n_0_[0]\,
      I2 => \half_tick_cnt_reg_n_0_[1]\,
      O => \half_tick_cnt[3]_i_2_n_0\
    );
\half_tick_cnt[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00140000"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \half_tick_cnt_reg_n_0_[4]\,
      I2 => \half_tick_cnt[4]_i_2_n_0\,
      I3 => \half_tick_cnt[7]_i_3_n_0\,
      I4 => done_r,
      O => half_tick_cnt(4)
    );
\half_tick_cnt[4]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \half_tick_cnt_reg_n_0_[3]\,
      I1 => \half_tick_cnt_reg_n_0_[1]\,
      I2 => \half_tick_cnt_reg_n_0_[0]\,
      I3 => \half_tick_cnt_reg_n_0_[2]\,
      O => \half_tick_cnt[4]_i_2_n_0\
    );
\half_tick_cnt[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00140000"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \half_tick_cnt_reg_n_0_[5]\,
      I2 => \half_tick_cnt[5]_i_2_n_0\,
      I3 => \half_tick_cnt[7]_i_3_n_0\,
      I4 => done_r,
      O => half_tick_cnt(5)
    );
\half_tick_cnt[5]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \half_tick_cnt_reg_n_0_[4]\,
      I1 => \half_tick_cnt_reg_n_0_[2]\,
      I2 => \half_tick_cnt_reg_n_0_[0]\,
      I3 => \half_tick_cnt_reg_n_0_[1]\,
      I4 => \half_tick_cnt_reg_n_0_[3]\,
      O => \half_tick_cnt[5]_i_2_n_0\
    );
\half_tick_cnt[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00140000"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \half_tick_cnt_reg_n_0_[6]\,
      I2 => \half_tick_cnt[7]_i_2_n_0\,
      I3 => \half_tick_cnt[7]_i_3_n_0\,
      I4 => done_r,
      O => half_tick_cnt(6)
    );
\half_tick_cnt[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000144400000000"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \half_tick_cnt_reg_n_0_[7]\,
      I2 => \half_tick_cnt_reg_n_0_[6]\,
      I3 => \half_tick_cnt[7]_i_2_n_0\,
      I4 => \half_tick_cnt[7]_i_3_n_0\,
      I5 => done_r,
      O => half_tick_cnt(7)
    );
\half_tick_cnt[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \half_tick_cnt_reg_n_0_[5]\,
      I1 => \half_tick_cnt_reg_n_0_[3]\,
      I2 => \half_tick_cnt_reg_n_0_[1]\,
      I3 => \half_tick_cnt_reg_n_0_[0]\,
      I4 => \half_tick_cnt_reg_n_0_[2]\,
      I5 => \half_tick_cnt_reg_n_0_[4]\,
      O => \half_tick_cnt[7]_i_2_n_0\
    );
\half_tick_cnt[7]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000000000"
    )
        port map (
      I0 => clk_div_r(7),
      I1 => \half_tick_cnt_reg_n_0_[7]\,
      I2 => clk_div_r(6),
      I3 => \half_tick_cnt_reg_n_0_[6]\,
      I4 => \half_tick_cnt[7]_i_4_n_0\,
      I5 => \half_tick_cnt[7]_i_5_n_0\,
      O => \half_tick_cnt[7]_i_3_n_0\
    );
\half_tick_cnt[7]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \half_tick_cnt_reg_n_0_[3]\,
      I1 => clk_div_r(3),
      I2 => clk_div_r(5),
      I3 => \half_tick_cnt_reg_n_0_[5]\,
      I4 => clk_div_r(4),
      I5 => \half_tick_cnt_reg_n_0_[4]\,
      O => \half_tick_cnt[7]_i_4_n_0\
    );
\half_tick_cnt[7]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => \half_tick_cnt_reg_n_0_[0]\,
      I1 => clk_div_r(0),
      I2 => clk_div_r(2),
      I3 => \half_tick_cnt_reg_n_0_[2]\,
      I4 => clk_div_r(1),
      I5 => \half_tick_cnt_reg_n_0_[1]\,
      O => \half_tick_cnt[7]_i_5_n_0\
    );
\half_tick_cnt_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sclk_r_reg_0,
      D => half_tick_cnt(0),
      Q => \half_tick_cnt_reg_n_0_[0]\
    );
\half_tick_cnt_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sclk_r_reg_0,
      D => half_tick_cnt(1),
      Q => \half_tick_cnt_reg_n_0_[1]\
    );
\half_tick_cnt_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sclk_r_reg_0,
      D => half_tick_cnt(2),
      Q => \half_tick_cnt_reg_n_0_[2]\
    );
\half_tick_cnt_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sclk_r_reg_0,
      D => half_tick_cnt(3),
      Q => \half_tick_cnt_reg_n_0_[3]\
    );
\half_tick_cnt_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sclk_r_reg_0,
      D => half_tick_cnt(4),
      Q => \half_tick_cnt_reg_n_0_[4]\
    );
\half_tick_cnt_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sclk_r_reg_0,
      D => half_tick_cnt(5),
      Q => \half_tick_cnt_reg_n_0_[5]\
    );
\half_tick_cnt_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sclk_r_reg_0,
      D => half_tick_cnt(6),
      Q => \half_tick_cnt_reg_n_0_[6]\
    );
\half_tick_cnt_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sclk_r_reg_0,
      D => half_tick_cnt(7),
      Q => \half_tick_cnt_reg_n_0_[7]\
    );
half_tick_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \half_tick_cnt[7]_i_3_n_0\,
      I2 => done_r,
      O => half_tick
    );
half_tick_reg: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sclk_r_reg_0,
      D => half_tick,
      Q => half_tick_reg_n_0
    );
mosi_r_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EBEFEBE3"
    )
        port map (
      I0 => p_0_in,
      I1 => done_r,
      I2 => \state__0\(0),
      I3 => mosi_r_i_2_n_0,
      I4 => \^mosi\,
      O => mosi_r_i_1_n_0
    );
mosi_r_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2AAA0000"
    )
        port map (
      I0 => half_tick_reg_n_0,
      I1 => \bit_cnt_reg_n_0_[2]\,
      I2 => \bit_cnt_reg_n_0_[1]\,
      I3 => \bit_cnt_reg_n_0_[0]\,
      I4 => step_reg_n_0,
      O => mosi_r_i_2_n_0
    );
mosi_r_reg: unisim.vcomponents.FDPE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => mosi_r_i_1_n_0,
      PRE => sclk_r_reg_0,
      Q => \^mosi\
    );
\rx_data_r[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => s00_axi_aresetn,
      I1 => done_r,
      I2 => \state__1\,
      I3 => \state__0\(0),
      O => \rx_data_r[7]_i_1_n_0\
    );
\rx_data_r_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_r[7]_i_1_n_0\,
      D => rx_shift_reg(0),
      Q => \rx_data_r_reg[7]_0\(0),
      R => '0'
    );
\rx_data_r_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_r[7]_i_1_n_0\,
      D => rx_shift_reg(1),
      Q => \rx_data_r_reg[7]_0\(1),
      R => '0'
    );
\rx_data_r_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_r[7]_i_1_n_0\,
      D => rx_shift_reg(2),
      Q => \rx_data_r_reg[7]_0\(2),
      R => '0'
    );
\rx_data_r_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_r[7]_i_1_n_0\,
      D => rx_shift_reg(3),
      Q => \rx_data_r_reg[7]_0\(3),
      R => '0'
    );
\rx_data_r_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_r[7]_i_1_n_0\,
      D => rx_shift_reg(4),
      Q => \rx_data_r_reg[7]_0\(4),
      R => '0'
    );
\rx_data_r_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_r[7]_i_1_n_0\,
      D => rx_shift_reg(5),
      Q => \rx_data_r_reg[7]_0\(5),
      R => '0'
    );
\rx_data_r_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_r[7]_i_1_n_0\,
      D => rx_shift_reg(6),
      Q => \rx_data_r_reg[7]_0\(6),
      R => '0'
    );
\rx_data_r_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \rx_data_r[7]_i_1_n_0\,
      D => rx_shift_reg(7),
      Q => \rx_data_r_reg[7]_0\(7),
      R => '0'
    );
\rx_shift_reg[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \state__0\(0),
      I1 => half_tick_reg_n_0,
      I2 => step_reg_n_0,
      I3 => done_r,
      O => rx_shift_reg_0
    );
\rx_shift_reg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => rx_shift_reg_0,
      CLR => sclk_r_reg_0,
      D => miso,
      Q => rx_shift_reg(0)
    );
\rx_shift_reg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => rx_shift_reg_0,
      CLR => sclk_r_reg_0,
      D => rx_shift_reg(0),
      Q => rx_shift_reg(1)
    );
\rx_shift_reg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => rx_shift_reg_0,
      CLR => sclk_r_reg_0,
      D => rx_shift_reg(1),
      Q => rx_shift_reg(2)
    );
\rx_shift_reg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => rx_shift_reg_0,
      CLR => sclk_r_reg_0,
      D => rx_shift_reg(2),
      Q => rx_shift_reg(3)
    );
\rx_shift_reg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => rx_shift_reg_0,
      CLR => sclk_r_reg_0,
      D => rx_shift_reg(3),
      Q => rx_shift_reg(4)
    );
\rx_shift_reg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => rx_shift_reg_0,
      CLR => sclk_r_reg_0,
      D => rx_shift_reg(4),
      Q => rx_shift_reg(5)
    );
\rx_shift_reg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => rx_shift_reg_0,
      CLR => sclk_r_reg_0,
      D => rx_shift_reg(5),
      Q => rx_shift_reg(6)
    );
\rx_shift_reg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => rx_shift_reg_0,
      CLR => sclk_r_reg_0,
      D => rx_shift_reg(6),
      Q => rx_shift_reg(7)
    );
sclk_r_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3408"
    )
        port map (
      I0 => half_tick_reg_n_0,
      I1 => done_r,
      I2 => \state__0\(0),
      I3 => \^sclk\,
      O => sclk_r_i_1_n_0
    );
sclk_r_reg: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sclk_r_reg_0,
      D => sclk_r_i_1_n_0,
      Q => \^sclk\
    );
ss_r_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FDC1"
    )
        port map (
      I0 => w_start,
      I1 => done_r,
      I2 => \state__0\(0),
      I3 => \^ss_n\,
      O => ss_r_i_1_n_0
    );
ss_r_reg: unisim.vcomponents.FDPE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => ss_r_i_1_n_0,
      PRE => sclk_r_reg_0,
      Q => \^ss_n\
    );
step_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF1D00C0"
    )
        port map (
      I0 => w_start,
      I1 => done_r,
      I2 => half_tick_reg_n_0,
      I3 => \state__0\(0),
      I4 => step_reg_n_0,
      O => step_i_1_n_0
    );
step_reg: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => sclk_r_reg_0,
      D => step_i_1_n_0,
      Q => step_reg_n_0
    );
\tx_shift_reg[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \state__0\(0),
      I1 => Q(0),
      I2 => done_r,
      O => tx_shift_reg(0)
    );
\tx_shift_reg[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAB8"
    )
        port map (
      I0 => in12(1),
      I1 => \state__0\(0),
      I2 => Q(1),
      I3 => done_r,
      O => tx_shift_reg(1)
    );
\tx_shift_reg[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAB8"
    )
        port map (
      I0 => in12(2),
      I1 => \state__0\(0),
      I2 => Q(2),
      I3 => done_r,
      O => tx_shift_reg(2)
    );
\tx_shift_reg[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAB8"
    )
        port map (
      I0 => in12(3),
      I1 => \state__0\(0),
      I2 => Q(3),
      I3 => done_r,
      O => tx_shift_reg(3)
    );
\tx_shift_reg[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAB8"
    )
        port map (
      I0 => in12(4),
      I1 => \state__0\(0),
      I2 => Q(4),
      I3 => done_r,
      O => tx_shift_reg(4)
    );
\tx_shift_reg[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAB8"
    )
        port map (
      I0 => in12(5),
      I1 => \state__0\(0),
      I2 => Q(5),
      I3 => done_r,
      O => tx_shift_reg(5)
    );
\tx_shift_reg[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAB8"
    )
        port map (
      I0 => in12(6),
      I1 => \state__0\(0),
      I2 => Q(6),
      I3 => done_r,
      O => tx_shift_reg(6)
    );
\tx_shift_reg[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"3B38"
    )
        port map (
      I0 => mosi_r_i_2_n_0,
      I1 => done_r,
      I2 => \state__0\(0),
      I3 => w_start,
      O => \tx_shift_reg[7]_i_1_n_0\
    );
\tx_shift_reg[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAB8"
    )
        port map (
      I0 => in12(7),
      I1 => \state__0\(0),
      I2 => Q(7),
      I3 => done_r,
      O => tx_shift_reg(7)
    );
\tx_shift_reg_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \tx_shift_reg[7]_i_1_n_0\,
      CLR => sclk_r_reg_0,
      D => tx_shift_reg(0),
      Q => in12(1)
    );
\tx_shift_reg_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \tx_shift_reg[7]_i_1_n_0\,
      CLR => sclk_r_reg_0,
      D => tx_shift_reg(1),
      Q => in12(2)
    );
\tx_shift_reg_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \tx_shift_reg[7]_i_1_n_0\,
      CLR => sclk_r_reg_0,
      D => tx_shift_reg(2),
      Q => in12(3)
    );
\tx_shift_reg_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \tx_shift_reg[7]_i_1_n_0\,
      CLR => sclk_r_reg_0,
      D => tx_shift_reg(3),
      Q => in12(4)
    );
\tx_shift_reg_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \tx_shift_reg[7]_i_1_n_0\,
      CLR => sclk_r_reg_0,
      D => tx_shift_reg(4),
      Q => in12(5)
    );
\tx_shift_reg_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \tx_shift_reg[7]_i_1_n_0\,
      CLR => sclk_r_reg_0,
      D => tx_shift_reg(5),
      Q => in12(6)
    );
\tx_shift_reg_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \tx_shift_reg[7]_i_1_n_0\,
      CLR => sclk_r_reg_0,
      D => tx_shift_reg(6),
      Q => in12(7)
    );
\tx_shift_reg_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \tx_shift_reg[7]_i_1_n_0\,
      CLR => sclk_r_reg_0,
      D => tx_shift_reg(7),
      Q => p_0_in
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_axi_spi_fnd_ip_0_0_axi_spi_fnd_ip_v1_0 is
  port (
    s00_axi_awready : out STD_LOGIC;
    s00_axi_wready : out STD_LOGIC;
    s00_axi_arready : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_rvalid : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    sclk : out STD_LOGIC;
    mosi : out STD_LOGIC;
    ss_n : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    miso : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_axi_spi_fnd_ip_0_0_axi_spi_fnd_ip_v1_0 : entity is "axi_spi_fnd_ip_v1_0";
end design_1_axi_spi_fnd_ip_0_0_axi_spi_fnd_ip_v1_0;

architecture STRUCTURE of design_1_axi_spi_fnd_ip_0_0_axi_spi_fnd_ip_v1_0 is
  signal axi_spi_fnd_ip_v1_0_S00_AXI_inst_n_1 : STD_LOGIC;
  signal busy_r : STD_LOGIC;
  signal done_r : STD_LOGIC;
  signal spi_brr : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal spi_rdr : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal spi_tdr : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal w_start : STD_LOGIC;
begin
U_SPI_MASTER: entity work.design_1_axi_spi_fnd_ip_0_0_spi_master
     port map (
      E(0) => done_r,
      Q(7 downto 0) => spi_tdr(7 downto 0),
      busy_r => busy_r,
      \clk_div_r_reg[7]_0\(7 downto 0) => spi_brr(7 downto 0),
      miso => miso,
      mosi => mosi,
      \rx_data_r_reg[7]_0\(7 downto 0) => spi_rdr(7 downto 0),
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
      sclk => sclk,
      sclk_r_reg_0 => axi_spi_fnd_ip_v1_0_S00_AXI_inst_n_1,
      ss_n => ss_n,
      w_start => w_start
    );
axi_spi_fnd_ip_v1_0_S00_AXI_inst: entity work.design_1_axi_spi_fnd_ip_0_0_axi_spi_fnd_ip_v1_0_S00_AXI
     port map (
      D(7 downto 0) => spi_rdr(7 downto 0),
      E(0) => done_r,
      Q(7 downto 0) => spi_tdr(7 downto 0),
      axi_arready_reg_0 => s00_axi_arready,
      axi_awready_reg_0 => s00_axi_awready,
      axi_wready_reg_0 => s00_axi_wready,
      busy_r => busy_r,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(1 downto 0) => s00_axi_araddr(1 downto 0),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_aresetn_0 => axi_spi_fnd_ip_v1_0_S00_AXI_inst_n_1,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(1 downto 0) => s00_axi_awaddr(1 downto 0),
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(31 downto 0) => s00_axi_rdata(31 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_rvalid => s00_axi_rvalid,
      s00_axi_wdata(31 downto 0) => s00_axi_wdata(31 downto 0),
      s00_axi_wstrb(3 downto 0) => s00_axi_wstrb(3 downto 0),
      s00_axi_wvalid => s00_axi_wvalid,
      \spi_brr_reg[7]_0\(7 downto 0) => spi_brr(7 downto 0),
      w_start => w_start
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_axi_spi_fnd_ip_0_0 is
  port (
    sclk : out STD_LOGIC;
    mosi : out STD_LOGIC;
    miso : in STD_LOGIC;
    ss_n : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_awready : out STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_wready : out STD_LOGIC;
    s00_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_arready : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_rvalid : out STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_axi_spi_fnd_ip_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_axi_spi_fnd_ip_0_0 : entity is "design_1_axi_spi_fnd_ip_0_0,axi_spi_fnd_ip_v1_0,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_axi_spi_fnd_ip_0_0 : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_axi_spi_fnd_ip_0_0 : entity is "axi_spi_fnd_ip_v1_0,Vivado 2020.2";
end design_1_axi_spi_fnd_ip_0_0;

architecture STRUCTURE of design_1_axi_spi_fnd_ip_0_0 is
  signal \<const0>\ : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of s00_axi_aclk : signal is "xilinx.com:signal:clock:1.0 S00_AXI_CLK CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of s00_axi_aclk : signal is "XIL_INTERFACENAME S00_AXI_CLK, ASSOCIATED_BUSIF S00_AXI, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 S00_AXI_RST RST";
  attribute X_INTERFACE_PARAMETER of s00_axi_aresetn : signal is "XIL_INTERFACENAME S00_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axi_arready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY";
  attribute X_INTERFACE_INFO of s00_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID";
  attribute X_INTERFACE_INFO of s00_axi_awready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY";
  attribute X_INTERFACE_INFO of s00_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID";
  attribute X_INTERFACE_INFO of s00_axi_bready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BREADY";
  attribute X_INTERFACE_INFO of s00_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BVALID";
  attribute X_INTERFACE_INFO of s00_axi_rready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RREADY";
  attribute X_INTERFACE_PARAMETER of s00_axi_rready : signal is "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 4, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 4, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RVALID";
  attribute X_INTERFACE_INFO of s00_axi_wready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WREADY";
  attribute X_INTERFACE_INFO of s00_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WVALID";
  attribute X_INTERFACE_INFO of s00_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR";
  attribute X_INTERFACE_INFO of s00_axi_arprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT";
  attribute X_INTERFACE_INFO of s00_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR";
  attribute X_INTERFACE_INFO of s00_axi_awprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT";
  attribute X_INTERFACE_INFO of s00_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BRESP";
  attribute X_INTERFACE_INFO of s00_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RDATA";
  attribute X_INTERFACE_INFO of s00_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RRESP";
  attribute X_INTERFACE_INFO of s00_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WDATA";
  attribute X_INTERFACE_INFO of s00_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB";
begin
  s00_axi_bresp(1) <= \<const0>\;
  s00_axi_bresp(0) <= \<const0>\;
  s00_axi_rresp(1) <= \<const0>\;
  s00_axi_rresp(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.design_1_axi_spi_fnd_ip_0_0_axi_spi_fnd_ip_v1_0
     port map (
      miso => miso,
      mosi => mosi,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(1 downto 0) => s00_axi_araddr(3 downto 2),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arready => s00_axi_arready,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(1 downto 0) => s00_axi_awaddr(3 downto 2),
      s00_axi_awready => s00_axi_awready,
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(31 downto 0) => s00_axi_rdata(31 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_rvalid => s00_axi_rvalid,
      s00_axi_wdata(31 downto 0) => s00_axi_wdata(31 downto 0),
      s00_axi_wready => s00_axi_wready,
      s00_axi_wstrb(3 downto 0) => s00_axi_wstrb(3 downto 0),
      s00_axi_wvalid => s00_axi_wvalid,
      sclk => sclk,
      ss_n => ss_n
    );
end STRUCTURE;
