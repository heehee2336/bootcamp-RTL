-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
-- Date        : Tue Nov 24 15:01:31 2026
-- Host        : DESKTOP-7CFQ9ND running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_uart_1_0_sim_netlist.vhdl
-- Design      : design_1_uart_1_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_rx is
  port (
    rx_done : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 7 downto 0 );
    rx : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    SR : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_rx;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_rx is
  signal \^d\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \FSM_sequential_state[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[0]_i_2__0_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[0]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[0]_i_4_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_1__0_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_2__0_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_4_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_5_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_6_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_7_n_0\ : STD_LOGIC;
  signal bit_idx : STD_LOGIC;
  signal \bit_idx[0]_i_1_n_0\ : STD_LOGIC;
  signal \bit_idx[1]_i_1_n_0\ : STD_LOGIC;
  signal \bit_idx[2]_i_1_n_0\ : STD_LOGIC;
  signal \bit_idx_reg_n_0_[0]\ : STD_LOGIC;
  signal \bit_idx_reg_n_0_[1]\ : STD_LOGIC;
  signal \bit_idx_reg_n_0_[2]\ : STD_LOGIC;
  signal clk_cnt : STD_LOGIC;
  signal \clk_cnt[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \clk_cnt[0]_i_2_n_0\ : STD_LOGIC;
  signal \clk_cnt[10]_i_10_n_0\ : STD_LOGIC;
  signal \clk_cnt[10]_i_11_n_0\ : STD_LOGIC;
  signal \clk_cnt[10]_i_2__0_n_0\ : STD_LOGIC;
  signal \clk_cnt[10]_i_3__0_n_0\ : STD_LOGIC;
  signal \clk_cnt[10]_i_4__0_n_0\ : STD_LOGIC;
  signal \clk_cnt[10]_i_5_n_0\ : STD_LOGIC;
  signal \clk_cnt[10]_i_6_n_0\ : STD_LOGIC;
  signal \clk_cnt[10]_i_7_n_0\ : STD_LOGIC;
  signal \clk_cnt[10]_i_8_n_0\ : STD_LOGIC;
  signal \clk_cnt[10]_i_9_n_0\ : STD_LOGIC;
  signal \clk_cnt[1]_i_1__0_n_0\ : STD_LOGIC;
  signal \clk_cnt[2]_i_1__0_n_0\ : STD_LOGIC;
  signal \clk_cnt[3]_i_1__0_n_0\ : STD_LOGIC;
  signal \clk_cnt[4]_i_1__0_n_0\ : STD_LOGIC;
  signal \clk_cnt[4]_i_2_n_0\ : STD_LOGIC;
  signal \clk_cnt[5]_i_1__0_n_0\ : STD_LOGIC;
  signal \clk_cnt[6]_i_1__0_n_0\ : STD_LOGIC;
  signal \clk_cnt[7]_i_1__0_n_0\ : STD_LOGIC;
  signal \clk_cnt[7]_i_2__0_n_0\ : STD_LOGIC;
  signal \clk_cnt[8]_i_1__0_n_0\ : STD_LOGIC;
  signal \clk_cnt[8]_i_2__0_n_0\ : STD_LOGIC;
  signal \clk_cnt[9]_i_1__0_n_0\ : STD_LOGIC;
  signal \clk_cnt[9]_i_2__0_n_0\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[0]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[10]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[1]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[2]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[3]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[4]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[5]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[6]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[7]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[8]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[9]\ : STD_LOGIC;
  signal \rx_data_r[0]_i_1_n_0\ : STD_LOGIC;
  signal \rx_data_r[1]_i_1_n_0\ : STD_LOGIC;
  signal \rx_data_r[2]_i_1_n_0\ : STD_LOGIC;
  signal \rx_data_r[3]_i_1_n_0\ : STD_LOGIC;
  signal \rx_data_r[4]_i_1_n_0\ : STD_LOGIC;
  signal \rx_data_r[5]_i_1_n_0\ : STD_LOGIC;
  signal \rx_data_r[6]_i_1_n_0\ : STD_LOGIC;
  signal \rx_data_r[7]_i_1_n_0\ : STD_LOGIC;
  signal \rx_data_r[7]_i_2_n_0\ : STD_LOGIC;
  signal \rx_data_r[7]_i_3_n_0\ : STD_LOGIC;
  signal \^rx_done\ : STD_LOGIC;
  signal rx_done_r_i_1_n_0 : STD_LOGIC;
  signal rx_sync : STD_LOGIC;
  signal rx_sync0 : STD_LOGIC;
  signal \state__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[0]_i_2__0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \FSM_sequential_state[0]_i_3\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_1__0\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_2__0\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_5\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_6\ : label is "soft_lutpair9";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "S_IDLE:00,S_START:01,S_DATA:10,S_STOP:11";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "S_IDLE:00,S_START:01,S_DATA:10,S_STOP:11";
  attribute SOFT_HLUTNM of \bit_idx[0]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \bit_idx[1]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \clk_cnt[0]_i_1__0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \clk_cnt[10]_i_10\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \clk_cnt[10]_i_11\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \clk_cnt[10]_i_3__0\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \clk_cnt[10]_i_6\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \clk_cnt[10]_i_8\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \clk_cnt[10]_i_9\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \clk_cnt[2]_i_1__0\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \clk_cnt[3]_i_1__0\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \clk_cnt[4]_i_2\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \clk_cnt[5]_i_1__0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \clk_cnt[6]_i_1__0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \clk_cnt[7]_i_2__0\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \rx_data_r[7]_i_3\ : label is "soft_lutpair3";
begin
  D(7 downto 0) <= \^d\(7 downto 0);
  rx_done <= \^rx_done\;
\FSM_sequential_state[0]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"01000101FCFFFCFC"
    )
        port map (
      I0 => \FSM_sequential_state[1]_i_4_n_0\,
      I1 => \FSM_sequential_state[1]_i_3_n_0\,
      I2 => \FSM_sequential_state[0]_i_2__0_n_0\,
      I3 => \FSM_sequential_state[0]_i_3_n_0\,
      I4 => \FSM_sequential_state[0]_i_4_n_0\,
      I5 => \state__0\(0),
      O => \FSM_sequential_state[0]_i_1__0_n_0\
    );
\FSM_sequential_state[0]_i_2__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => \state__0\(1),
      I1 => \state__0\(0),
      I2 => rx_sync,
      O => \FSM_sequential_state[0]_i_2__0_n_0\
    );
\FSM_sequential_state[0]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[9]\,
      I1 => \clk_cnt_reg_n_0_[6]\,
      I2 => \FSM_sequential_state[1]_i_5_n_0\,
      O => \FSM_sequential_state[0]_i_3_n_0\
    );
\FSM_sequential_state[0]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020000000000000"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \state__0\(1),
      I2 => \clk_cnt_reg_n_0_[0]\,
      I3 => \clk_cnt_reg_n_0_[1]\,
      I4 => \clk_cnt_reg_n_0_[7]\,
      I5 => \clk_cnt_reg_n_0_[4]\,
      O => \FSM_sequential_state[0]_i_4_n_0\
    );
\FSM_sequential_state[1]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"33CC36CC"
    )
        port map (
      I0 => \FSM_sequential_state[1]_i_2__0_n_0\,
      I1 => \state__0\(1),
      I2 => \FSM_sequential_state[1]_i_3_n_0\,
      I3 => \state__0\(0),
      I4 => \FSM_sequential_state[1]_i_4_n_0\,
      O => \FSM_sequential_state[1]_i_1__0_n_0\
    );
\FSM_sequential_state[1]_i_2__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0002"
    )
        port map (
      I0 => \FSM_sequential_state[0]_i_4_n_0\,
      I1 => \FSM_sequential_state[1]_i_5_n_0\,
      I2 => \clk_cnt_reg_n_0_[6]\,
      I3 => \clk_cnt_reg_n_0_[9]\,
      O => \FSM_sequential_state[1]_i_2__0_n_0\
    );
\FSM_sequential_state[1]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000080000"
    )
        port map (
      I0 => \clk_cnt[4]_i_2_n_0\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => \FSM_sequential_state[1]_i_5_n_0\,
      I4 => \FSM_sequential_state[1]_i_6_n_0\,
      I5 => \FSM_sequential_state[1]_i_7_n_0\,
      O => \FSM_sequential_state[1]_i_3_n_0\
    );
\FSM_sequential_state[1]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000004"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[0]\,
      I1 => \state__0\(1),
      I2 => \clk_cnt[10]_i_3__0_n_0\,
      I3 => \clk_cnt_reg_n_0_[9]\,
      I4 => \clk_cnt_reg_n_0_[6]\,
      I5 => \FSM_sequential_state[1]_i_5_n_0\,
      O => \FSM_sequential_state[1]_i_4_n_0\
    );
\FSM_sequential_state[1]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFBF"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[2]\,
      I1 => \clk_cnt_reg_n_0_[5]\,
      I2 => \clk_cnt_reg_n_0_[8]\,
      I3 => \clk_cnt_reg_n_0_[10]\,
      I4 => \clk_cnt_reg_n_0_[3]\,
      O => \FSM_sequential_state[1]_i_5_n_0\
    );
\FSM_sequential_state[1]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[4]\,
      I1 => \clk_cnt_reg_n_0_[6]\,
      I2 => \clk_cnt_reg_n_0_[7]\,
      I3 => \clk_cnt_reg_n_0_[9]\,
      O => \FSM_sequential_state[1]_i_6_n_0\
    );
\FSM_sequential_state[1]_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => \bit_idx_reg_n_0_[1]\,
      I1 => \bit_idx_reg_n_0_[0]\,
      I2 => \bit_idx_reg_n_0_[2]\,
      O => \FSM_sequential_state[1]_i_7_n_0\
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => SR(0),
      D => \FSM_sequential_state[0]_i_1__0_n_0\,
      Q => \state__0\(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => SR(0),
      D => \FSM_sequential_state[1]_i_1__0_n_0\,
      Q => \state__0\(1)
    );
\bit_idx[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4FE0"
    )
        port map (
      I0 => \state__0\(1),
      I1 => rx_sync,
      I2 => bit_idx,
      I3 => \bit_idx_reg_n_0_[0]\,
      O => \bit_idx[0]_i_1_n_0\
    );
\bit_idx[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"74FFB800"
    )
        port map (
      I0 => \bit_idx_reg_n_0_[0]\,
      I1 => \state__0\(1),
      I2 => rx_sync,
      I3 => bit_idx,
      I4 => \bit_idx_reg_n_0_[1]\,
      O => \bit_idx[1]_i_1_n_0\
    );
\bit_idx[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7F70FFFF8F800000"
    )
        port map (
      I0 => \bit_idx_reg_n_0_[1]\,
      I1 => \bit_idx_reg_n_0_[0]\,
      I2 => \state__0\(1),
      I3 => rx_sync,
      I4 => bit_idx,
      I5 => \bit_idx_reg_n_0_[2]\,
      O => \bit_idx[2]_i_1_n_0\
    );
\bit_idx[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000500050C050005"
    )
        port map (
      I0 => rx_sync,
      I1 => \FSM_sequential_state[1]_i_6_n_0\,
      I2 => \state__0\(0),
      I3 => \state__0\(1),
      I4 => \clk_cnt[4]_i_2_n_0\,
      I5 => \FSM_sequential_state[1]_i_5_n_0\,
      O => bit_idx
    );
\bit_idx_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => SR(0),
      D => \bit_idx[0]_i_1_n_0\,
      Q => \bit_idx_reg_n_0_[0]\
    );
\bit_idx_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => SR(0),
      D => \bit_idx[1]_i_1_n_0\,
      Q => \bit_idx_reg_n_0_[1]\
    );
\bit_idx_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => SR(0),
      D => \bit_idx[2]_i_1_n_0\,
      Q => \bit_idx_reg_n_0_[2]\
    );
\clk_cnt[0]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04FE045E"
    )
        port map (
      I0 => \state__0\(0),
      I1 => rx_sync,
      I2 => \state__0\(1),
      I3 => \clk_cnt_reg_n_0_[0]\,
      I4 => \clk_cnt[0]_i_2_n_0\,
      O => \clk_cnt[0]_i_1__0_n_0\
    );
\clk_cnt[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FEFFFFFFFFFFFFFF"
    )
        port map (
      I0 => \FSM_sequential_state[1]_i_5_n_0\,
      I1 => \clk_cnt_reg_n_0_[6]\,
      I2 => \clk_cnt_reg_n_0_[9]\,
      I3 => \clk_cnt_reg_n_0_[1]\,
      I4 => \clk_cnt_reg_n_0_[4]\,
      I5 => \clk_cnt_reg_n_0_[7]\,
      O => \clk_cnt[0]_i_2_n_0\
    );
\clk_cnt[10]_i_10\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \state__0\(1),
      I1 => \clk_cnt_reg_n_0_[1]\,
      O => \clk_cnt[10]_i_10_n_0\
    );
\clk_cnt[10]_i_11\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \state__0\(1),
      O => \clk_cnt[10]_i_11_n_0\
    );
\clk_cnt[10]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"EF"
    )
        port map (
      I0 => \state__0\(1),
      I1 => \state__0\(0),
      I2 => rx_sync,
      O => clk_cnt
    );
\clk_cnt[10]_i_2__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B400"
    )
        port map (
      I0 => \clk_cnt[10]_i_3__0_n_0\,
      I1 => \clk_cnt[10]_i_4__0_n_0\,
      I2 => \clk_cnt_reg_n_0_[10]\,
      I3 => \clk_cnt[10]_i_5_n_0\,
      O => \clk_cnt[10]_i_2__0_n_0\
    );
\clk_cnt[10]_i_3__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[7]\,
      I1 => \clk_cnt_reg_n_0_[4]\,
      I2 => \clk_cnt_reg_n_0_[1]\,
      O => \clk_cnt[10]_i_3__0_n_0\
    );
\clk_cnt[10]_i_4__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[5]\,
      I1 => \clk_cnt_reg_n_0_[8]\,
      I2 => \clk_cnt[10]_i_6_n_0\,
      I3 => \clk_cnt_reg_n_0_[0]\,
      I4 => \clk_cnt_reg_n_0_[6]\,
      I5 => \clk_cnt_reg_n_0_[9]\,
      O => \clk_cnt[10]_i_4__0_n_0\
    );
\clk_cnt[10]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFEFFFEFFFE"
    )
        port map (
      I0 => \clk_cnt[10]_i_7_n_0\,
      I1 => \clk_cnt[10]_i_8_n_0\,
      I2 => \clk_cnt[10]_i_9_n_0\,
      I3 => \clk_cnt[10]_i_10_n_0\,
      I4 => \FSM_sequential_state[1]_i_5_n_0\,
      I5 => \clk_cnt[10]_i_11_n_0\,
      O => \clk_cnt[10]_i_5_n_0\
    );
\clk_cnt[10]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[2]\,
      I1 => \clk_cnt_reg_n_0_[3]\,
      O => \clk_cnt[10]_i_6_n_0\
    );
\clk_cnt[10]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFE0F5E0E0E0E0E0"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[6]\,
      I1 => \clk_cnt_reg_n_0_[9]\,
      I2 => \state__0\(0),
      I3 => \state__0\(1),
      I4 => \clk_cnt_reg_n_0_[7]\,
      I5 => \clk_cnt_reg_n_0_[0]\,
      O => \clk_cnt[10]_i_7_n_0\
    );
\clk_cnt[10]_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A03CEC3C"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[1]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => \clk_cnt_reg_n_0_[0]\,
      I4 => \clk_cnt_reg_n_0_[9]\,
      O => \clk_cnt[10]_i_8_n_0\
    );
\clk_cnt[10]_i_9\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"88F0F8F0"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[0]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => \clk_cnt_reg_n_0_[4]\,
      I4 => \clk_cnt_reg_n_0_[7]\,
      O => \clk_cnt[10]_i_9_n_0\
    );
\clk_cnt[1]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"606060606060FF60"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[0]\,
      I1 => \clk_cnt_reg_n_0_[1]\,
      I2 => \clk_cnt[10]_i_5_n_0\,
      I3 => rx_sync,
      I4 => \state__0\(0),
      I5 => \state__0\(1),
      O => \clk_cnt[1]_i_1__0_n_0\
    );
\clk_cnt[2]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7800"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[1]\,
      I1 => \clk_cnt_reg_n_0_[0]\,
      I2 => \clk_cnt_reg_n_0_[2]\,
      I3 => \clk_cnt[10]_i_5_n_0\,
      O => \clk_cnt[2]_i_1__0_n_0\
    );
\clk_cnt[3]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7F800000"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[2]\,
      I1 => \clk_cnt_reg_n_0_[0]\,
      I2 => \clk_cnt_reg_n_0_[1]\,
      I3 => \clk_cnt_reg_n_0_[3]\,
      I4 => \clk_cnt[10]_i_5_n_0\,
      O => \clk_cnt[3]_i_1__0_n_0\
    );
\clk_cnt[4]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7F800000"
    )
        port map (
      I0 => \clk_cnt[4]_i_2_n_0\,
      I1 => \clk_cnt_reg_n_0_[2]\,
      I2 => \clk_cnt_reg_n_0_[3]\,
      I3 => \clk_cnt_reg_n_0_[4]\,
      I4 => \clk_cnt[10]_i_5_n_0\,
      O => \clk_cnt[4]_i_1__0_n_0\
    );
\clk_cnt[4]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[0]\,
      I1 => \clk_cnt_reg_n_0_[1]\,
      O => \clk_cnt[4]_i_2_n_0\
    );
\clk_cnt[5]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7800"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[4]\,
      I1 => \clk_cnt[7]_i_2__0_n_0\,
      I2 => \clk_cnt_reg_n_0_[5]\,
      I3 => \clk_cnt[10]_i_5_n_0\,
      O => \clk_cnt[5]_i_1__0_n_0\
    );
\clk_cnt[6]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7F800000"
    )
        port map (
      I0 => \clk_cnt[7]_i_2__0_n_0\,
      I1 => \clk_cnt_reg_n_0_[4]\,
      I2 => \clk_cnt_reg_n_0_[5]\,
      I3 => \clk_cnt_reg_n_0_[6]\,
      I4 => \clk_cnt[10]_i_5_n_0\,
      O => \clk_cnt[6]_i_1__0_n_0\
    );
\clk_cnt[7]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFF800000000000"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[5]\,
      I1 => \clk_cnt_reg_n_0_[6]\,
      I2 => \clk_cnt[7]_i_2__0_n_0\,
      I3 => \clk_cnt_reg_n_0_[4]\,
      I4 => \clk_cnt_reg_n_0_[7]\,
      I5 => \clk_cnt[10]_i_5_n_0\,
      O => \clk_cnt[7]_i_1__0_n_0\
    );
\clk_cnt[7]_i_2__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[3]\,
      I1 => \clk_cnt_reg_n_0_[2]\,
      I2 => \clk_cnt_reg_n_0_[1]\,
      I3 => \clk_cnt_reg_n_0_[0]\,
      O => \clk_cnt[7]_i_2__0_n_0\
    );
\clk_cnt[8]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"606060606060FF60"
    )
        port map (
      I0 => \clk_cnt[8]_i_2__0_n_0\,
      I1 => \clk_cnt_reg_n_0_[8]\,
      I2 => \clk_cnt[10]_i_5_n_0\,
      I3 => rx_sync,
      I4 => \state__0\(0),
      I5 => \state__0\(1),
      O => \clk_cnt[8]_i_1__0_n_0\
    );
\clk_cnt[8]_i_2__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000080000000"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[2]\,
      I1 => \clk_cnt_reg_n_0_[3]\,
      I2 => \clk_cnt_reg_n_0_[6]\,
      I3 => \clk_cnt_reg_n_0_[5]\,
      I4 => \clk_cnt_reg_n_0_[0]\,
      I5 => \clk_cnt[10]_i_3__0_n_0\,
      O => \clk_cnt[8]_i_2__0_n_0\
    );
\clk_cnt[9]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B400"
    )
        port map (
      I0 => \clk_cnt[10]_i_3__0_n_0\,
      I1 => \clk_cnt[9]_i_2__0_n_0\,
      I2 => \clk_cnt_reg_n_0_[9]\,
      I3 => \clk_cnt[10]_i_5_n_0\,
      O => \clk_cnt[9]_i_1__0_n_0\
    );
\clk_cnt[9]_i_2__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[5]\,
      I1 => \clk_cnt_reg_n_0_[8]\,
      I2 => \clk_cnt_reg_n_0_[0]\,
      I3 => \clk_cnt_reg_n_0_[6]\,
      I4 => \clk_cnt_reg_n_0_[3]\,
      I5 => \clk_cnt_reg_n_0_[2]\,
      O => \clk_cnt[9]_i_2__0_n_0\
    );
\clk_cnt_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => clk_cnt,
      CLR => SR(0),
      D => \clk_cnt[0]_i_1__0_n_0\,
      Q => \clk_cnt_reg_n_0_[0]\
    );
\clk_cnt_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => clk_cnt,
      CLR => SR(0),
      D => \clk_cnt[10]_i_2__0_n_0\,
      Q => \clk_cnt_reg_n_0_[10]\
    );
\clk_cnt_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => clk_cnt,
      CLR => SR(0),
      D => \clk_cnt[1]_i_1__0_n_0\,
      Q => \clk_cnt_reg_n_0_[1]\
    );
\clk_cnt_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => clk_cnt,
      CLR => SR(0),
      D => \clk_cnt[2]_i_1__0_n_0\,
      Q => \clk_cnt_reg_n_0_[2]\
    );
\clk_cnt_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => clk_cnt,
      CLR => SR(0),
      D => \clk_cnt[3]_i_1__0_n_0\,
      Q => \clk_cnt_reg_n_0_[3]\
    );
\clk_cnt_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => clk_cnt,
      CLR => SR(0),
      D => \clk_cnt[4]_i_1__0_n_0\,
      Q => \clk_cnt_reg_n_0_[4]\
    );
\clk_cnt_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => clk_cnt,
      CLR => SR(0),
      D => \clk_cnt[5]_i_1__0_n_0\,
      Q => \clk_cnt_reg_n_0_[5]\
    );
\clk_cnt_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => clk_cnt,
      CLR => SR(0),
      D => \clk_cnt[6]_i_1__0_n_0\,
      Q => \clk_cnt_reg_n_0_[6]\
    );
\clk_cnt_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => clk_cnt,
      CLR => SR(0),
      D => \clk_cnt[7]_i_1__0_n_0\,
      Q => \clk_cnt_reg_n_0_[7]\
    );
\clk_cnt_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => clk_cnt,
      CLR => SR(0),
      D => \clk_cnt[8]_i_1__0_n_0\,
      Q => \clk_cnt_reg_n_0_[8]\
    );
\clk_cnt_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => clk_cnt,
      CLR => SR(0),
      D => \clk_cnt[9]_i_1__0_n_0\,
      Q => \clk_cnt_reg_n_0_[9]\
    );
\rx_data_r[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFEFFFF00020000"
    )
        port map (
      I0 => rx_sync,
      I1 => \bit_idx_reg_n_0_[2]\,
      I2 => \bit_idx_reg_n_0_[1]\,
      I3 => \bit_idx_reg_n_0_[0]\,
      I4 => \rx_data_r[7]_i_2_n_0\,
      I5 => \^d\(0),
      O => \rx_data_r[0]_i_1_n_0\
    );
\rx_data_r[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFBFFFF00080000"
    )
        port map (
      I0 => rx_sync,
      I1 => \bit_idx_reg_n_0_[0]\,
      I2 => \bit_idx_reg_n_0_[1]\,
      I3 => \bit_idx_reg_n_0_[2]\,
      I4 => \rx_data_r[7]_i_2_n_0\,
      I5 => \^d\(1),
      O => \rx_data_r[1]_i_1_n_0\
    );
\rx_data_r[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFEFFFFF00200000"
    )
        port map (
      I0 => rx_sync,
      I1 => \bit_idx_reg_n_0_[2]\,
      I2 => \bit_idx_reg_n_0_[1]\,
      I3 => \bit_idx_reg_n_0_[0]\,
      I4 => \rx_data_r[7]_i_2_n_0\,
      I5 => \^d\(2),
      O => \rx_data_r[2]_i_1_n_0\
    );
\rx_data_r[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFFFFFF20000000"
    )
        port map (
      I0 => rx_sync,
      I1 => \bit_idx_reg_n_0_[2]\,
      I2 => \bit_idx_reg_n_0_[0]\,
      I3 => \bit_idx_reg_n_0_[1]\,
      I4 => \rx_data_r[7]_i_2_n_0\,
      I5 => \^d\(3),
      O => \rx_data_r[3]_i_1_n_0\
    );
\rx_data_r[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFEFFFFF00200000"
    )
        port map (
      I0 => rx_sync,
      I1 => \bit_idx_reg_n_0_[1]\,
      I2 => \bit_idx_reg_n_0_[2]\,
      I3 => \bit_idx_reg_n_0_[0]\,
      I4 => \rx_data_r[7]_i_2_n_0\,
      I5 => \^d\(4),
      O => \rx_data_r[4]_i_1_n_0\
    );
\rx_data_r[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFBFFFFF00800000"
    )
        port map (
      I0 => rx_sync,
      I1 => \bit_idx_reg_n_0_[0]\,
      I2 => \bit_idx_reg_n_0_[2]\,
      I3 => \bit_idx_reg_n_0_[1]\,
      I4 => \rx_data_r[7]_i_2_n_0\,
      I5 => \^d\(5),
      O => \rx_data_r[5]_i_1_n_0\
    );
\rx_data_r[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFBFFFFF00800000"
    )
        port map (
      I0 => rx_sync,
      I1 => \bit_idx_reg_n_0_[2]\,
      I2 => \bit_idx_reg_n_0_[1]\,
      I3 => \bit_idx_reg_n_0_[0]\,
      I4 => \rx_data_r[7]_i_2_n_0\,
      I5 => \^d\(6),
      O => \rx_data_r[6]_i_1_n_0\
    );
\rx_data_r[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BFFFFFFF80000000"
    )
        port map (
      I0 => rx_sync,
      I1 => \rx_data_r[7]_i_2_n_0\,
      I2 => \bit_idx_reg_n_0_[2]\,
      I3 => \bit_idx_reg_n_0_[0]\,
      I4 => \bit_idx_reg_n_0_[1]\,
      I5 => \^d\(7),
      O => \rx_data_r[7]_i_1_n_0\
    );
\rx_data_r[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000010000"
    )
        port map (
      I0 => \FSM_sequential_state[1]_i_5_n_0\,
      I1 => \clk_cnt_reg_n_0_[6]\,
      I2 => \clk_cnt_reg_n_0_[9]\,
      I3 => \clk_cnt[10]_i_3__0_n_0\,
      I4 => \rx_data_r[7]_i_3_n_0\,
      I5 => \state__0\(0),
      O => \rx_data_r[7]_i_2_n_0\
    );
\rx_data_r[7]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \state__0\(1),
      I1 => \clk_cnt_reg_n_0_[0]\,
      O => \rx_data_r[7]_i_3_n_0\
    );
\rx_data_r_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => SR(0),
      D => \rx_data_r[0]_i_1_n_0\,
      Q => \^d\(0)
    );
\rx_data_r_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => SR(0),
      D => \rx_data_r[1]_i_1_n_0\,
      Q => \^d\(1)
    );
\rx_data_r_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => SR(0),
      D => \rx_data_r[2]_i_1_n_0\,
      Q => \^d\(2)
    );
\rx_data_r_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => SR(0),
      D => \rx_data_r[3]_i_1_n_0\,
      Q => \^d\(3)
    );
\rx_data_r_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => SR(0),
      D => \rx_data_r[4]_i_1_n_0\,
      Q => \^d\(4)
    );
\rx_data_r_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => SR(0),
      D => \rx_data_r[5]_i_1_n_0\,
      Q => \^d\(5)
    );
\rx_data_r_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => SR(0),
      D => \rx_data_r[6]_i_1_n_0\,
      Q => \^d\(6)
    );
\rx_data_r_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => SR(0),
      D => \rx_data_r[7]_i_1_n_0\,
      Q => \^d\(7)
    );
rx_done_r_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFF011000000"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[0]\,
      I1 => \clk_cnt[0]_i_2_n_0\,
      I2 => rx_sync,
      I3 => \state__0\(0),
      I4 => \state__0\(1),
      I5 => \^rx_done\,
      O => rx_done_r_i_1_n_0
    );
rx_done_r_reg: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => SR(0),
      D => rx_done_r_i_1_n_0,
      Q => \^rx_done\
    );
rx_sync0_reg: unisim.vcomponents.FDPE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rx,
      PRE => SR(0),
      Q => rx_sync0
    );
rx_sync_reg: unisim.vcomponents.FDPE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rx_sync0,
      PRE => SR(0),
      Q => rx_sync
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_tx is
  port (
    tx_busy_r : out STD_LOGIC;
    tx : out STD_LOGIC;
    tx_start : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    \tx_data_r_reg[7]_0\ : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_tx;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_tx is
  signal \FSM_sequential_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[0]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_2_n_0\ : STD_LOGIC;
  signal \bit_idx[0]_i_1_n_0\ : STD_LOGIC;
  signal \bit_idx[1]_i_1_n_0\ : STD_LOGIC;
  signal \bit_idx[2]_i_1_n_0\ : STD_LOGIC;
  signal \bit_idx_reg_n_0_[0]\ : STD_LOGIC;
  signal \bit_idx_reg_n_0_[1]\ : STD_LOGIC;
  signal \bit_idx_reg_n_0_[2]\ : STD_LOGIC;
  signal clk_cnt : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal \clk_cnt[10]_i_1_n_0\ : STD_LOGIC;
  signal \clk_cnt[10]_i_3_n_0\ : STD_LOGIC;
  signal \clk_cnt[10]_i_4_n_0\ : STD_LOGIC;
  signal \clk_cnt[6]_i_2_n_0\ : STD_LOGIC;
  signal \clk_cnt[6]_i_3_n_0\ : STD_LOGIC;
  signal \clk_cnt[7]_i_2_n_0\ : STD_LOGIC;
  signal \clk_cnt[8]_i_2_n_0\ : STD_LOGIC;
  signal \clk_cnt[9]_i_2_n_0\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[0]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[10]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[1]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[2]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[3]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[4]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[5]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[6]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[7]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[8]\ : STD_LOGIC;
  signal \clk_cnt_reg_n_0_[9]\ : STD_LOGIC;
  signal \state__0\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal tx_data_r : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal tx_data_r_0 : STD_LOGIC;
  signal tx_done_r : STD_LOGIC;
  signal tx_r : STD_LOGIC;
  signal tx_r_i_3_n_0 : STD_LOGIC;
  signal tx_r_i_4_n_0 : STD_LOGIC;
  signal tx_r_i_5_n_0 : STD_LOGIC;
  signal tx_r_i_6_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[0]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_1\ : label is "soft_lutpair13";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "S_IDLE:00,S_START:01,S_DATA:10,S_STOP:11";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "S_IDLE:00,S_START:01,S_DATA:10,S_STOP:11";
  attribute SOFT_HLUTNM of \clk_cnt[0]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \clk_cnt[10]_i_3\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \clk_cnt[1]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \clk_cnt[7]_i_2\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \clk_cnt[8]_i_2\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \clk_cnt[9]_i_2\ : label is "soft_lutpair12";
begin
\FSM_sequential_state[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0F0222E"
    )
        port map (
      I0 => tx_start,
      I1 => tx_done_r,
      I2 => \FSM_sequential_state[1]_i_2_n_0\,
      I3 => \FSM_sequential_state[0]_i_2_n_0\,
      I4 => \state__0\(0),
      O => \FSM_sequential_state[0]_i_1_n_0\
    );
\FSM_sequential_state[0]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => \bit_idx_reg_n_0_[1]\,
      I1 => \bit_idx_reg_n_0_[0]\,
      I2 => \bit_idx_reg_n_0_[2]\,
      O => \FSM_sequential_state[0]_i_2_n_0\
    );
\FSM_sequential_state[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B4"
    )
        port map (
      I0 => \FSM_sequential_state[1]_i_2_n_0\,
      I1 => \state__0\(0),
      I2 => tx_done_r,
      O => \FSM_sequential_state[1]_i_1_n_0\
    );
\FSM_sequential_state[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[3]\,
      I1 => \clk_cnt_reg_n_0_[4]\,
      I2 => \clk_cnt_reg_n_0_[10]\,
      I3 => \clk_cnt_reg_n_0_[7]\,
      I4 => \clk_cnt_reg_n_0_[2]\,
      I5 => \clk_cnt[10]_i_4_n_0\,
      O => \FSM_sequential_state[1]_i_2_n_0\
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => SR(0),
      D => \FSM_sequential_state[0]_i_1_n_0\,
      Q => \state__0\(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => SR(0),
      D => \FSM_sequential_state[1]_i_1_n_0\,
      Q => tx_done_r
    );
\bit_idx[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCCCCCB3CC00CCCC"
    )
        port map (
      I0 => \bit_idx_reg_n_0_[2]\,
      I1 => \bit_idx_reg_n_0_[0]\,
      I2 => \bit_idx_reg_n_0_[1]\,
      I3 => \FSM_sequential_state[1]_i_2_n_0\,
      I4 => \state__0\(0),
      I5 => tx_done_r,
      O => \bit_idx[0]_i_1_n_0\
    );
\bit_idx[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0F0F0BCF000F0F0"
    )
        port map (
      I0 => \bit_idx_reg_n_0_[2]\,
      I1 => \bit_idx_reg_n_0_[0]\,
      I2 => \bit_idx_reg_n_0_[1]\,
      I3 => \FSM_sequential_state[1]_i_2_n_0\,
      I4 => \state__0\(0),
      I5 => tx_done_r,
      O => \bit_idx[1]_i_1_n_0\
    );
\bit_idx[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAEAAA00AAAA"
    )
        port map (
      I0 => \bit_idx_reg_n_0_[2]\,
      I1 => \bit_idx_reg_n_0_[0]\,
      I2 => \bit_idx_reg_n_0_[1]\,
      I3 => \FSM_sequential_state[1]_i_2_n_0\,
      I4 => \state__0\(0),
      I5 => tx_done_r,
      O => \bit_idx[2]_i_1_n_0\
    );
\bit_idx_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => SR(0),
      D => \bit_idx[0]_i_1_n_0\,
      Q => \bit_idx_reg_n_0_[0]\
    );
\bit_idx_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => SR(0),
      D => \bit_idx[1]_i_1_n_0\,
      Q => \bit_idx_reg_n_0_[1]\
    );
\bit_idx_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      CLR => SR(0),
      D => \bit_idx[2]_i_1_n_0\,
      Q => \bit_idx_reg_n_0_[2]\
    );
\clk_cnt[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"0E"
    )
        port map (
      I0 => tx_done_r,
      I1 => \state__0\(0),
      I2 => \clk_cnt_reg_n_0_[0]\,
      O => clk_cnt(0)
    );
\clk_cnt[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => tx_done_r,
      I1 => \state__0\(0),
      I2 => tx_start,
      O => \clk_cnt[10]_i_1_n_0\
    );
\clk_cnt[10]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E000E00000E0E000"
    )
        port map (
      I0 => \state__0\(0),
      I1 => tx_done_r,
      I2 => \FSM_sequential_state[1]_i_2_n_0\,
      I3 => \clk_cnt_reg_n_0_[10]\,
      I4 => \clk_cnt[10]_i_3_n_0\,
      I5 => \clk_cnt[10]_i_4_n_0\,
      O => clk_cnt(10)
    );
\clk_cnt[10]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[4]\,
      I1 => \clk_cnt_reg_n_0_[2]\,
      I2 => \clk_cnt_reg_n_0_[3]\,
      I3 => \clk_cnt_reg_n_0_[7]\,
      O => \clk_cnt[10]_i_3_n_0\
    );
\clk_cnt[10]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[8]\,
      I1 => \clk_cnt_reg_n_0_[5]\,
      I2 => \clk_cnt_reg_n_0_[0]\,
      I3 => \clk_cnt_reg_n_0_[1]\,
      I4 => \clk_cnt_reg_n_0_[6]\,
      I5 => \clk_cnt_reg_n_0_[9]\,
      O => \clk_cnt[10]_i_4_n_0\
    );
\clk_cnt[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00E0E000"
    )
        port map (
      I0 => \state__0\(0),
      I1 => tx_done_r,
      I2 => \FSM_sequential_state[1]_i_2_n_0\,
      I3 => \clk_cnt_reg_n_0_[1]\,
      I4 => \clk_cnt_reg_n_0_[0]\,
      O => clk_cnt(1)
    );
\clk_cnt[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00E0E000E000E000"
    )
        port map (
      I0 => \state__0\(0),
      I1 => tx_done_r,
      I2 => \FSM_sequential_state[1]_i_2_n_0\,
      I3 => \clk_cnt_reg_n_0_[2]\,
      I4 => \clk_cnt_reg_n_0_[0]\,
      I5 => \clk_cnt_reg_n_0_[1]\,
      O => clk_cnt(2)
    );
\clk_cnt[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E000E00000E0E000"
    )
        port map (
      I0 => \state__0\(0),
      I1 => tx_done_r,
      I2 => \FSM_sequential_state[1]_i_2_n_0\,
      I3 => \clk_cnt_reg_n_0_[3]\,
      I4 => \clk_cnt_reg_n_0_[2]\,
      I5 => \clk_cnt[6]_i_3_n_0\,
      O => clk_cnt(3)
    );
\clk_cnt[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8080808008808080"
    )
        port map (
      I0 => \clk_cnt[6]_i_2_n_0\,
      I1 => \FSM_sequential_state[1]_i_2_n_0\,
      I2 => \clk_cnt_reg_n_0_[4]\,
      I3 => \clk_cnt_reg_n_0_[3]\,
      I4 => \clk_cnt_reg_n_0_[2]\,
      I5 => \clk_cnt[6]_i_3_n_0\,
      O => clk_cnt(4)
    );
\clk_cnt[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E000E00000E0E000"
    )
        port map (
      I0 => \state__0\(0),
      I1 => tx_done_r,
      I2 => \FSM_sequential_state[1]_i_2_n_0\,
      I3 => \clk_cnt_reg_n_0_[5]\,
      I4 => \clk_cnt[7]_i_2_n_0\,
      I5 => \clk_cnt[6]_i_3_n_0\,
      O => clk_cnt(5)
    );
\clk_cnt[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8080808008808080"
    )
        port map (
      I0 => \clk_cnt[6]_i_2_n_0\,
      I1 => \FSM_sequential_state[1]_i_2_n_0\,
      I2 => \clk_cnt_reg_n_0_[6]\,
      I3 => \clk_cnt[7]_i_2_n_0\,
      I4 => \clk_cnt_reg_n_0_[5]\,
      I5 => \clk_cnt[6]_i_3_n_0\,
      O => clk_cnt(6)
    );
\clk_cnt[6]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \state__0\(0),
      I1 => tx_done_r,
      O => \clk_cnt[6]_i_2_n_0\
    );
\clk_cnt[6]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[0]\,
      I1 => \clk_cnt_reg_n_0_[1]\,
      O => \clk_cnt[6]_i_3_n_0\
    );
\clk_cnt[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E000E00000E0E000"
    )
        port map (
      I0 => \state__0\(0),
      I1 => tx_done_r,
      I2 => \FSM_sequential_state[1]_i_2_n_0\,
      I3 => \clk_cnt_reg_n_0_[7]\,
      I4 => \clk_cnt[7]_i_2_n_0\,
      I5 => \clk_cnt[8]_i_2_n_0\,
      O => clk_cnt(7)
    );
\clk_cnt[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[3]\,
      I1 => \clk_cnt_reg_n_0_[2]\,
      I2 => \clk_cnt_reg_n_0_[4]\,
      O => \clk_cnt[7]_i_2_n_0\
    );
\clk_cnt[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E000E00000E0E000"
    )
        port map (
      I0 => \state__0\(0),
      I1 => tx_done_r,
      I2 => \FSM_sequential_state[1]_i_2_n_0\,
      I3 => \clk_cnt_reg_n_0_[8]\,
      I4 => \clk_cnt[10]_i_3_n_0\,
      I5 => \clk_cnt[8]_i_2_n_0\,
      O => clk_cnt(8)
    );
\clk_cnt[8]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[5]\,
      I1 => \clk_cnt_reg_n_0_[0]\,
      I2 => \clk_cnt_reg_n_0_[1]\,
      I3 => \clk_cnt_reg_n_0_[6]\,
      O => \clk_cnt[8]_i_2_n_0\
    );
\clk_cnt[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E000E00000E0E000"
    )
        port map (
      I0 => \state__0\(0),
      I1 => tx_done_r,
      I2 => \FSM_sequential_state[1]_i_2_n_0\,
      I3 => \clk_cnt_reg_n_0_[9]\,
      I4 => \clk_cnt[10]_i_3_n_0\,
      I5 => \clk_cnt[9]_i_2_n_0\,
      O => clk_cnt(9)
    );
\clk_cnt[9]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => \clk_cnt_reg_n_0_[6]\,
      I1 => \clk_cnt_reg_n_0_[1]\,
      I2 => \clk_cnt_reg_n_0_[0]\,
      I3 => \clk_cnt_reg_n_0_[5]\,
      I4 => \clk_cnt_reg_n_0_[8]\,
      O => \clk_cnt[9]_i_2_n_0\
    );
\clk_cnt_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \clk_cnt[10]_i_1_n_0\,
      CLR => SR(0),
      D => clk_cnt(0),
      Q => \clk_cnt_reg_n_0_[0]\
    );
\clk_cnt_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \clk_cnt[10]_i_1_n_0\,
      CLR => SR(0),
      D => clk_cnt(10),
      Q => \clk_cnt_reg_n_0_[10]\
    );
\clk_cnt_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \clk_cnt[10]_i_1_n_0\,
      CLR => SR(0),
      D => clk_cnt(1),
      Q => \clk_cnt_reg_n_0_[1]\
    );
\clk_cnt_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \clk_cnt[10]_i_1_n_0\,
      CLR => SR(0),
      D => clk_cnt(2),
      Q => \clk_cnt_reg_n_0_[2]\
    );
\clk_cnt_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \clk_cnt[10]_i_1_n_0\,
      CLR => SR(0),
      D => clk_cnt(3),
      Q => \clk_cnt_reg_n_0_[3]\
    );
\clk_cnt_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \clk_cnt[10]_i_1_n_0\,
      CLR => SR(0),
      D => clk_cnt(4),
      Q => \clk_cnt_reg_n_0_[4]\
    );
\clk_cnt_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \clk_cnt[10]_i_1_n_0\,
      CLR => SR(0),
      D => clk_cnt(5),
      Q => \clk_cnt_reg_n_0_[5]\
    );
\clk_cnt_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \clk_cnt[10]_i_1_n_0\,
      CLR => SR(0),
      D => clk_cnt(6),
      Q => \clk_cnt_reg_n_0_[6]\
    );
\clk_cnt_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \clk_cnt[10]_i_1_n_0\,
      CLR => SR(0),
      D => clk_cnt(7),
      Q => \clk_cnt_reg_n_0_[7]\
    );
\clk_cnt_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \clk_cnt[10]_i_1_n_0\,
      CLR => SR(0),
      D => clk_cnt(8),
      Q => \clk_cnt_reg_n_0_[8]\
    );
\clk_cnt_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => \clk_cnt[10]_i_1_n_0\,
      CLR => SR(0),
      D => clk_cnt(9),
      Q => \clk_cnt_reg_n_0_[9]\
    );
tx_busy_r_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => tx_done_r,
      I1 => \state__0\(0),
      O => tx_data_r_0
    );
tx_busy_r_reg: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => tx_data_r_0,
      CLR => SR(0),
      D => tx_start,
      Q => tx_busy_r
    );
\tx_data_r_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => tx_data_r_0,
      CLR => SR(0),
      D => \tx_data_r_reg[7]_0\(0),
      Q => tx_data_r(0)
    );
\tx_data_r_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => tx_data_r_0,
      CLR => SR(0),
      D => \tx_data_r_reg[7]_0\(1),
      Q => tx_data_r(1)
    );
\tx_data_r_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => tx_data_r_0,
      CLR => SR(0),
      D => \tx_data_r_reg[7]_0\(2),
      Q => tx_data_r(2)
    );
\tx_data_r_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => tx_data_r_0,
      CLR => SR(0),
      D => \tx_data_r_reg[7]_0\(3),
      Q => tx_data_r(3)
    );
\tx_data_r_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => tx_data_r_0,
      CLR => SR(0),
      D => \tx_data_r_reg[7]_0\(4),
      Q => tx_data_r(4)
    );
\tx_data_r_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => tx_data_r_0,
      CLR => SR(0),
      D => \tx_data_r_reg[7]_0\(5),
      Q => tx_data_r(5)
    );
\tx_data_r_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => tx_data_r_0,
      CLR => SR(0),
      D => \tx_data_r_reg[7]_0\(6),
      Q => tx_data_r(6)
    );
\tx_data_r_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axi_aclk,
      CE => tx_data_r_0,
      CLR => SR(0),
      D => \tx_data_r_reg[7]_0\(7),
      Q => tx_data_r(7)
    );
tx_r_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFEFEFF"
    )
        port map (
      I0 => tx_r_i_3_n_0,
      I1 => tx_r_i_4_n_0,
      I2 => tx_r_i_5_n_0,
      I3 => \state__0\(0),
      I4 => tx_done_r,
      I5 => tx_r_i_6_n_0,
      O => tx_r
    );
tx_r_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0404040000000400"
    )
        port map (
      I0 => \bit_idx_reg_n_0_[1]\,
      I1 => tx_done_r,
      I2 => \bit_idx_reg_n_0_[0]\,
      I3 => tx_data_r(0),
      I4 => \bit_idx_reg_n_0_[2]\,
      I5 => tx_data_r(4),
      O => tx_r_i_3_n_0
    );
tx_r_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4040400000004000"
    )
        port map (
      I0 => \bit_idx_reg_n_0_[1]\,
      I1 => \bit_idx_reg_n_0_[0]\,
      I2 => tx_done_r,
      I3 => tx_data_r(1),
      I4 => \bit_idx_reg_n_0_[2]\,
      I5 => tx_data_r(5),
      O => tx_r_i_4_n_0
    );
tx_r_i_5: unisim.vcomponents.LUT6
    generic map(
      INIT => X"80C0800000000000"
    )
        port map (
      I0 => tx_data_r(7),
      I1 => \bit_idx_reg_n_0_[0]\,
      I2 => \bit_idx_reg_n_0_[1]\,
      I3 => \bit_idx_reg_n_0_[2]\,
      I4 => tx_data_r(3),
      I5 => tx_done_r,
      O => tx_r_i_5_n_0
    );
tx_r_i_6: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0808080000000800"
    )
        port map (
      I0 => \bit_idx_reg_n_0_[1]\,
      I1 => tx_done_r,
      I2 => \bit_idx_reg_n_0_[0]\,
      I3 => tx_data_r(2),
      I4 => \bit_idx_reg_n_0_[2]\,
      I5 => tx_data_r(6),
      O => tx_r_i_6_n_0
    );
tx_r_reg: unisim.vcomponents.FDPE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tx_r,
      PRE => SR(0),
      Q => tx
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_v1_0_S00_AXI is
  port (
    axi_awready_reg_0 : out STD_LOGIC;
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    axi_wready_reg_0 : out STD_LOGIC;
    tx_start : out STD_LOGIC;
    axi_arready_reg_0 : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    axi_rvalid_reg_0 : out STD_LOGIC;
    intr : out STD_LOGIC;
    \uart_tdr_reg[7]_0\ : out STD_LOGIC_VECTOR ( 7 downto 0 );
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_arvalid : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    s00_axi_aresetn : in STD_LOGIC;
    tx_busy_r : in STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    D : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_v1_0_S00_AXI;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_v1_0_S00_AXI is
  signal \^sr\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal aw_en_i_1_n_0 : STD_LOGIC;
  signal aw_en_reg_n_0 : STD_LOGIC;
  signal axi_araddr : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \axi_araddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_araddr[3]_i_1_n_0\ : STD_LOGIC;
  signal axi_arready0 : STD_LOGIC;
  signal \^axi_arready_reg_0\ : STD_LOGIC;
  signal \axi_awaddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_awaddr[3]_i_1_n_0\ : STD_LOGIC;
  signal axi_awready_i_1_n_0 : STD_LOGIC;
  signal \^axi_awready_reg_0\ : STD_LOGIC;
  signal axi_bvalid_i_1_n_0 : STD_LOGIC;
  signal axi_rvalid_i_1_n_0 : STD_LOGIC;
  signal \^axi_rvalid_reg_0\ : STD_LOGIC;
  signal \axi_wready0__0\ : STD_LOGIC;
  signal \^axi_wready_reg_0\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal p_1_out : STD_LOGIC_VECTOR ( 7 to 7 );
  signal reg_data_out : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal rx_flag : STD_LOGIC;
  signal rx_flag_i_1_n_0 : STD_LOGIC;
  signal rx_flag_i_2_n_0 : STD_LOGIC;
  signal rx_ie : STD_LOGIC;
  signal \^s00_axi_bvalid\ : STD_LOGIC;
  signal slv_reg_rden : STD_LOGIC;
  signal \^tx_start\ : STD_LOGIC;
  signal tx_start_r3_out : STD_LOGIC;
  signal uart_cr : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal uart_cr_0 : STD_LOGIC;
  signal \uart_rdr_reg_n_0_[0]\ : STD_LOGIC;
  signal \uart_rdr_reg_n_0_[1]\ : STD_LOGIC;
  signal \uart_rdr_reg_n_0_[2]\ : STD_LOGIC;
  signal \uart_rdr_reg_n_0_[3]\ : STD_LOGIC;
  signal \uart_rdr_reg_n_0_[4]\ : STD_LOGIC;
  signal \uart_rdr_reg_n_0_[5]\ : STD_LOGIC;
  signal \uart_rdr_reg_n_0_[6]\ : STD_LOGIC;
  signal \uart_rdr_reg_n_0_[7]\ : STD_LOGIC;
  signal uart_tdr : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \axi_araddr[3]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of axi_arready_i_1 : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of axi_awready_i_1 : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \axi_rdata[10]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \axi_rdata[11]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \axi_rdata[12]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \axi_rdata[13]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \axi_rdata[14]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \axi_rdata[15]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \axi_rdata[16]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \axi_rdata[17]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \axi_rdata[18]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \axi_rdata[19]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \axi_rdata[20]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \axi_rdata[21]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \axi_rdata[22]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \axi_rdata[23]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \axi_rdata[24]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \axi_rdata[25]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \axi_rdata[26]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \axi_rdata[27]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \axi_rdata[28]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \axi_rdata[29]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \axi_rdata[30]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \axi_rdata[31]_i_2\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \axi_rdata[8]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \axi_rdata[9]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of axi_rvalid_i_1 : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of axi_wready0 : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of rx_flag_i_2 : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \tx_data_r[0]_i_1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \tx_data_r[1]_i_1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \tx_data_r[2]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \tx_data_r[3]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \tx_data_r[4]_i_1\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \tx_data_r[5]_i_1\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \tx_data_r[6]_i_1\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \tx_data_r[7]_i_1\ : label is "soft_lutpair30";
begin
  SR(0) <= \^sr\(0);
  axi_arready_reg_0 <= \^axi_arready_reg_0\;
  axi_awready_reg_0 <= \^axi_awready_reg_0\;
  axi_rvalid_reg_0 <= \^axi_rvalid_reg_0\;
  axi_wready_reg_0 <= \^axi_wready_reg_0\;
  s00_axi_bvalid <= \^s00_axi_bvalid\;
  tx_start <= \^tx_start\;
aw_en_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BFFF8CCC8CCC8CCC"
    )
        port map (
      I0 => \^axi_awready_reg_0\,
      I1 => aw_en_reg_n_0,
      I2 => s00_axi_awvalid,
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
      S => \^sr\(0)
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
      R => \^sr\(0)
    );
\axi_araddr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[3]_i_1_n_0\,
      Q => axi_araddr(3),
      R => \^sr\(0)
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
      R => \^sr\(0)
    );
\axi_awaddr[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFBFFF00008000"
    )
        port map (
      I0 => s00_axi_awaddr(0),
      I1 => s00_axi_wvalid,
      I2 => s00_axi_awvalid,
      I3 => aw_en_reg_n_0,
      I4 => \^axi_awready_reg_0\,
      I5 => p_0_in(0),
      O => \axi_awaddr[2]_i_1_n_0\
    );
\axi_awaddr[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFBFFF00008000"
    )
        port map (
      I0 => s00_axi_awaddr(1),
      I1 => s00_axi_wvalid,
      I2 => s00_axi_awvalid,
      I3 => aw_en_reg_n_0,
      I4 => \^axi_awready_reg_0\,
      I5 => p_0_in(1),
      O => \axi_awaddr[3]_i_1_n_0\
    );
\axi_awaddr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[2]_i_1_n_0\,
      Q => p_0_in(0),
      R => \^sr\(0)
    );
\axi_awaddr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[3]_i_1_n_0\,
      Q => p_0_in(1),
      R => \^sr\(0)
    );
axi_awready_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => s00_axi_wvalid,
      I1 => s00_axi_awvalid,
      I2 => aw_en_reg_n_0,
      I3 => \^axi_awready_reg_0\,
      O => axi_awready_i_1_n_0
    );
axi_awready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_awready_i_1_n_0,
      Q => \^axi_awready_reg_0\,
      R => \^sr\(0)
    );
axi_bvalid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FFFF80008000"
    )
        port map (
      I0 => s00_axi_wvalid,
      I1 => s00_axi_awvalid,
      I2 => \^axi_wready_reg_0\,
      I3 => \^axi_awready_reg_0\,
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
      R => \^sr\(0)
    );
\axi_rdata[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAFFF0CCAA00F0CC"
    )
        port map (
      I0 => rx_ie,
      I1 => tx_busy_r,
      I2 => uart_tdr(0),
      I3 => axi_araddr(2),
      I4 => axi_araddr(3),
      I5 => \uart_rdr_reg_n_0_[0]\,
      O => reg_data_out(0)
    );
\axi_rdata[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(10),
      O => reg_data_out(10)
    );
\axi_rdata[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(11),
      O => reg_data_out(11)
    );
\axi_rdata[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(12),
      O => reg_data_out(12)
    );
\axi_rdata[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(13),
      O => reg_data_out(13)
    );
\axi_rdata[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(14),
      O => reg_data_out(14)
    );
\axi_rdata[15]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(15),
      O => reg_data_out(15)
    );
\axi_rdata[16]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(16),
      O => reg_data_out(16)
    );
\axi_rdata[17]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(17),
      O => reg_data_out(17)
    );
\axi_rdata[18]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(18),
      O => reg_data_out(18)
    );
\axi_rdata[19]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(19),
      O => reg_data_out(19)
    );
\axi_rdata[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAFFF0CCAA00F0CC"
    )
        port map (
      I0 => uart_cr(1),
      I1 => rx_flag,
      I2 => uart_tdr(1),
      I3 => axi_araddr(2),
      I4 => axi_araddr(3),
      I5 => \uart_rdr_reg_n_0_[1]\,
      O => reg_data_out(1)
    );
\axi_rdata[20]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(20),
      O => reg_data_out(20)
    );
\axi_rdata[21]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(21),
      O => reg_data_out(21)
    );
\axi_rdata[22]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(22),
      O => reg_data_out(22)
    );
\axi_rdata[23]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(23),
      O => reg_data_out(23)
    );
\axi_rdata[24]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(24),
      O => reg_data_out(24)
    );
\axi_rdata[25]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(25),
      O => reg_data_out(25)
    );
\axi_rdata[26]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(26),
      O => reg_data_out(26)
    );
\axi_rdata[27]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(27),
      O => reg_data_out(27)
    );
\axi_rdata[28]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(28),
      O => reg_data_out(28)
    );
\axi_rdata[29]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(29),
      O => reg_data_out(29)
    );
\axi_rdata[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFC0A0C0"
    )
        port map (
      I0 => uart_cr(2),
      I1 => uart_tdr(2),
      I2 => axi_araddr(2),
      I3 => axi_araddr(3),
      I4 => \uart_rdr_reg_n_0_[2]\,
      O => reg_data_out(2)
    );
\axi_rdata[30]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(30),
      O => reg_data_out(30)
    );
\axi_rdata[31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => \^axi_rvalid_reg_0\,
      I1 => s00_axi_arvalid,
      I2 => \^axi_arready_reg_0\,
      O => slv_reg_rden
    );
\axi_rdata[31]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(31),
      O => reg_data_out(31)
    );
\axi_rdata[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFC0A0C0"
    )
        port map (
      I0 => uart_cr(3),
      I1 => uart_tdr(3),
      I2 => axi_araddr(2),
      I3 => axi_araddr(3),
      I4 => \uart_rdr_reg_n_0_[3]\,
      O => reg_data_out(3)
    );
\axi_rdata[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFC0A0C0"
    )
        port map (
      I0 => uart_cr(4),
      I1 => uart_tdr(4),
      I2 => axi_araddr(2),
      I3 => axi_araddr(3),
      I4 => \uart_rdr_reg_n_0_[4]\,
      O => reg_data_out(4)
    );
\axi_rdata[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFC0A0C0"
    )
        port map (
      I0 => uart_cr(5),
      I1 => uart_tdr(5),
      I2 => axi_araddr(2),
      I3 => axi_araddr(3),
      I4 => \uart_rdr_reg_n_0_[5]\,
      O => reg_data_out(5)
    );
\axi_rdata[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFC0A0C0"
    )
        port map (
      I0 => uart_cr(6),
      I1 => uart_tdr(6),
      I2 => axi_araddr(2),
      I3 => axi_araddr(3),
      I4 => \uart_rdr_reg_n_0_[6]\,
      O => reg_data_out(6)
    );
\axi_rdata[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AFC0A0C0"
    )
        port map (
      I0 => uart_cr(7),
      I1 => uart_tdr(7),
      I2 => axi_araddr(2),
      I3 => axi_araddr(3),
      I4 => \uart_rdr_reg_n_0_[7]\,
      O => reg_data_out(7)
    );
\axi_rdata[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(8),
      O => reg_data_out(8)
    );
\axi_rdata[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => axi_araddr(3),
      I1 => axi_araddr(2),
      I2 => uart_cr(9),
      O => reg_data_out(9)
    );
\axi_rdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(0),
      Q => s00_axi_rdata(0),
      R => \^sr\(0)
    );
\axi_rdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(10),
      Q => s00_axi_rdata(10),
      R => \^sr\(0)
    );
\axi_rdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(11),
      Q => s00_axi_rdata(11),
      R => \^sr\(0)
    );
\axi_rdata_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(12),
      Q => s00_axi_rdata(12),
      R => \^sr\(0)
    );
\axi_rdata_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(13),
      Q => s00_axi_rdata(13),
      R => \^sr\(0)
    );
\axi_rdata_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(14),
      Q => s00_axi_rdata(14),
      R => \^sr\(0)
    );
\axi_rdata_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(15),
      Q => s00_axi_rdata(15),
      R => \^sr\(0)
    );
\axi_rdata_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(16),
      Q => s00_axi_rdata(16),
      R => \^sr\(0)
    );
\axi_rdata_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(17),
      Q => s00_axi_rdata(17),
      R => \^sr\(0)
    );
\axi_rdata_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(18),
      Q => s00_axi_rdata(18),
      R => \^sr\(0)
    );
\axi_rdata_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(19),
      Q => s00_axi_rdata(19),
      R => \^sr\(0)
    );
\axi_rdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(1),
      Q => s00_axi_rdata(1),
      R => \^sr\(0)
    );
\axi_rdata_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(20),
      Q => s00_axi_rdata(20),
      R => \^sr\(0)
    );
\axi_rdata_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(21),
      Q => s00_axi_rdata(21),
      R => \^sr\(0)
    );
\axi_rdata_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(22),
      Q => s00_axi_rdata(22),
      R => \^sr\(0)
    );
\axi_rdata_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(23),
      Q => s00_axi_rdata(23),
      R => \^sr\(0)
    );
\axi_rdata_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(24),
      Q => s00_axi_rdata(24),
      R => \^sr\(0)
    );
\axi_rdata_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(25),
      Q => s00_axi_rdata(25),
      R => \^sr\(0)
    );
\axi_rdata_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(26),
      Q => s00_axi_rdata(26),
      R => \^sr\(0)
    );
\axi_rdata_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(27),
      Q => s00_axi_rdata(27),
      R => \^sr\(0)
    );
\axi_rdata_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(28),
      Q => s00_axi_rdata(28),
      R => \^sr\(0)
    );
\axi_rdata_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(29),
      Q => s00_axi_rdata(29),
      R => \^sr\(0)
    );
\axi_rdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(2),
      Q => s00_axi_rdata(2),
      R => \^sr\(0)
    );
\axi_rdata_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(30),
      Q => s00_axi_rdata(30),
      R => \^sr\(0)
    );
\axi_rdata_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(31),
      Q => s00_axi_rdata(31),
      R => \^sr\(0)
    );
\axi_rdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(3),
      Q => s00_axi_rdata(3),
      R => \^sr\(0)
    );
\axi_rdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(4),
      Q => s00_axi_rdata(4),
      R => \^sr\(0)
    );
\axi_rdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(5),
      Q => s00_axi_rdata(5),
      R => \^sr\(0)
    );
\axi_rdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(6),
      Q => s00_axi_rdata(6),
      R => \^sr\(0)
    );
\axi_rdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(7),
      Q => s00_axi_rdata(7),
      R => \^sr\(0)
    );
\axi_rdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(8),
      Q => s00_axi_rdata(8),
      R => \^sr\(0)
    );
\axi_rdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(9),
      Q => s00_axi_rdata(9),
      R => \^sr\(0)
    );
axi_rvalid_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7444"
    )
        port map (
      I0 => s00_axi_rready,
      I1 => \^axi_rvalid_reg_0\,
      I2 => s00_axi_arvalid,
      I3 => \^axi_arready_reg_0\,
      O => axi_rvalid_i_1_n_0
    );
axi_rvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_rvalid_i_1_n_0,
      Q => \^axi_rvalid_reg_0\,
      R => \^sr\(0)
    );
axi_wready0: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => s00_axi_wvalid,
      I1 => s00_axi_awvalid,
      I2 => \^axi_wready_reg_0\,
      I3 => aw_en_reg_n_0,
      O => \axi_wready0__0\
    );
axi_wready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_wready0__0\,
      Q => \^axi_wready_reg_0\,
      R => \^sr\(0)
    );
intr_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => rx_ie,
      I1 => E(0),
      O => intr
    );
rx_flag_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E0E0E0E0E000E0E0"
    )
        port map (
      I0 => E(0),
      I1 => rx_flag,
      I2 => s00_axi_aresetn,
      I3 => axi_araddr(2),
      I4 => axi_araddr(3),
      I5 => rx_flag_i_2_n_0,
      O => rx_flag_i_1_n_0
    );
rx_flag_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F7"
    )
        port map (
      I0 => \^axi_arready_reg_0\,
      I1 => s00_axi_arvalid,
      I2 => \^axi_rvalid_reg_0\,
      O => rx_flag_i_2_n_0
    );
rx_flag_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rx_flag_i_1_n_0,
      Q => rx_flag,
      R => '0'
    );
\tx_data_r[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => uart_tdr(0),
      I1 => \^tx_start\,
      O => \uart_tdr_reg[7]_0\(0)
    );
\tx_data_r[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => uart_tdr(1),
      I1 => \^tx_start\,
      O => \uart_tdr_reg[7]_0\(1)
    );
\tx_data_r[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => uart_tdr(2),
      I1 => \^tx_start\,
      O => \uart_tdr_reg[7]_0\(2)
    );
\tx_data_r[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => uart_tdr(3),
      I1 => \^tx_start\,
      O => \uart_tdr_reg[7]_0\(3)
    );
\tx_data_r[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => uart_tdr(4),
      I1 => \^tx_start\,
      O => \uart_tdr_reg[7]_0\(4)
    );
\tx_data_r[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => uart_tdr(5),
      I1 => \^tx_start\,
      O => \uart_tdr_reg[7]_0\(5)
    );
\tx_data_r[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => uart_tdr(6),
      I1 => \^tx_start\,
      O => \uart_tdr_reg[7]_0\(6)
    );
\tx_data_r[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => uart_tdr(7),
      I1 => \^tx_start\,
      O => \uart_tdr_reg[7]_0\(7)
    );
tx_r_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s00_axi_aresetn,
      O => \^sr\(0)
    );
tx_start_r_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4000000000000000"
    )
        port map (
      I0 => p_0_in(1),
      I1 => p_0_in(0),
      I2 => s00_axi_awvalid,
      I3 => s00_axi_wvalid,
      I4 => \^axi_wready_reg_0\,
      I5 => \^axi_awready_reg_0\,
      O => tx_start_r3_out
    );
tx_start_r_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tx_start_r3_out,
      Q => \^tx_start\,
      R => \^sr\(0)
    );
\uart_cr[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => s00_axi_awvalid,
      I1 => s00_axi_wvalid,
      I2 => \^axi_wready_reg_0\,
      I3 => \^axi_awready_reg_0\,
      I4 => p_0_in(1),
      I5 => p_0_in(0),
      O => uart_cr_0
    );
\uart_cr_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(0),
      Q => rx_ie,
      R => \^sr\(0)
    );
\uart_cr_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(10),
      Q => uart_cr(10),
      R => \^sr\(0)
    );
\uart_cr_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(11),
      Q => uart_cr(11),
      R => \^sr\(0)
    );
\uart_cr_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(12),
      Q => uart_cr(12),
      R => \^sr\(0)
    );
\uart_cr_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(13),
      Q => uart_cr(13),
      R => \^sr\(0)
    );
\uart_cr_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(14),
      Q => uart_cr(14),
      R => \^sr\(0)
    );
\uart_cr_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(15),
      Q => uart_cr(15),
      R => \^sr\(0)
    );
\uart_cr_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(16),
      Q => uart_cr(16),
      R => \^sr\(0)
    );
\uart_cr_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(17),
      Q => uart_cr(17),
      R => \^sr\(0)
    );
\uart_cr_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(18),
      Q => uart_cr(18),
      R => \^sr\(0)
    );
\uart_cr_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(19),
      Q => uart_cr(19),
      R => \^sr\(0)
    );
\uart_cr_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(1),
      Q => uart_cr(1),
      R => \^sr\(0)
    );
\uart_cr_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(20),
      Q => uart_cr(20),
      R => \^sr\(0)
    );
\uart_cr_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(21),
      Q => uart_cr(21),
      R => \^sr\(0)
    );
\uart_cr_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(22),
      Q => uart_cr(22),
      R => \^sr\(0)
    );
\uart_cr_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(23),
      Q => uart_cr(23),
      R => \^sr\(0)
    );
\uart_cr_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(24),
      Q => uart_cr(24),
      R => \^sr\(0)
    );
\uart_cr_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(25),
      Q => uart_cr(25),
      R => \^sr\(0)
    );
\uart_cr_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(26),
      Q => uart_cr(26),
      R => \^sr\(0)
    );
\uart_cr_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(27),
      Q => uart_cr(27),
      R => \^sr\(0)
    );
\uart_cr_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(28),
      Q => uart_cr(28),
      R => \^sr\(0)
    );
\uart_cr_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(29),
      Q => uart_cr(29),
      R => \^sr\(0)
    );
\uart_cr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(2),
      Q => uart_cr(2),
      R => \^sr\(0)
    );
\uart_cr_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(30),
      Q => uart_cr(30),
      R => \^sr\(0)
    );
\uart_cr_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(31),
      Q => uart_cr(31),
      R => \^sr\(0)
    );
\uart_cr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(3),
      Q => uart_cr(3),
      R => \^sr\(0)
    );
\uart_cr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(4),
      Q => uart_cr(4),
      R => \^sr\(0)
    );
\uart_cr_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(5),
      Q => uart_cr(5),
      R => \^sr\(0)
    );
\uart_cr_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(6),
      Q => uart_cr(6),
      R => \^sr\(0)
    );
\uart_cr_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(7),
      Q => uart_cr(7),
      R => \^sr\(0)
    );
\uart_cr_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(8),
      Q => uart_cr(8),
      R => \^sr\(0)
    );
\uart_cr_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => uart_cr_0,
      D => s00_axi_wdata(9),
      Q => uart_cr(9),
      R => \^sr\(0)
    );
\uart_rdr_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(0),
      Q => \uart_rdr_reg_n_0_[0]\,
      R => \^sr\(0)
    );
\uart_rdr_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(1),
      Q => \uart_rdr_reg_n_0_[1]\,
      R => \^sr\(0)
    );
\uart_rdr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(2),
      Q => \uart_rdr_reg_n_0_[2]\,
      R => \^sr\(0)
    );
\uart_rdr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(3),
      Q => \uart_rdr_reg_n_0_[3]\,
      R => \^sr\(0)
    );
\uart_rdr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(4),
      Q => \uart_rdr_reg_n_0_[4]\,
      R => \^sr\(0)
    );
\uart_rdr_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(5),
      Q => \uart_rdr_reg_n_0_[5]\,
      R => \^sr\(0)
    );
\uart_rdr_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(6),
      Q => \uart_rdr_reg_n_0_[6]\,
      R => \^sr\(0)
    );
\uart_rdr_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(7),
      Q => \uart_rdr_reg_n_0_[7]\,
      R => \^sr\(0)
    );
\uart_tdr[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4000000000000000"
    )
        port map (
      I0 => p_0_in(1),
      I1 => p_0_in(0),
      I2 => \^axi_awready_reg_0\,
      I3 => \^axi_wready_reg_0\,
      I4 => s00_axi_wvalid,
      I5 => s00_axi_awvalid,
      O => p_1_out(7)
    );
\uart_tdr_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_out(7),
      D => s00_axi_wdata(0),
      Q => uart_tdr(0),
      R => \^sr\(0)
    );
\uart_tdr_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_out(7),
      D => s00_axi_wdata(1),
      Q => uart_tdr(1),
      R => \^sr\(0)
    );
\uart_tdr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_out(7),
      D => s00_axi_wdata(2),
      Q => uart_tdr(2),
      R => \^sr\(0)
    );
\uart_tdr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_out(7),
      D => s00_axi_wdata(3),
      Q => uart_tdr(3),
      R => \^sr\(0)
    );
\uart_tdr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_out(7),
      D => s00_axi_wdata(4),
      Q => uart_tdr(4),
      R => \^sr\(0)
    );
\uart_tdr_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_out(7),
      D => s00_axi_wdata(5),
      Q => uart_tdr(5),
      R => \^sr\(0)
    );
\uart_tdr_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_out(7),
      D => s00_axi_wdata(6),
      Q => uart_tdr(6),
      R => \^sr\(0)
    );
\uart_tdr_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_out(7),
      D => s00_axi_wdata(7),
      Q => uart_tdr(7),
      R => \^sr\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart is
  port (
    tx_busy_r : out STD_LOGIC;
    tx : out STD_LOGIC;
    rx_done : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 7 downto 0 );
    tx_start : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    rx : in STD_LOGIC;
    \tx_data_r_reg[7]\ : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart is
begin
UART_RX: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_rx
     port map (
      D(7 downto 0) => D(7 downto 0),
      SR(0) => SR(0),
      rx => rx,
      rx_done => rx_done,
      s00_axi_aclk => s00_axi_aclk
    );
UART_TX: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_tx
     port map (
      SR(0) => SR(0),
      s00_axi_aclk => s00_axi_aclk,
      tx => tx,
      tx_busy_r => tx_busy_r,
      \tx_data_r_reg[7]_0\(7 downto 0) => \tx_data_r_reg[7]\(7 downto 0),
      tx_start => tx_start
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_v1_0 is
  port (
    s00_axi_awready : out STD_LOGIC;
    s00_axi_wready : out STD_LOGIC;
    s00_axi_arready : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    tx : out STD_LOGIC;
    axi_rvalid_reg : out STD_LOGIC;
    intr : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    rx : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_v1_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_v1_0 is
  signal rx_done : STD_LOGIC;
  signal tx_busy_r : STD_LOGIC;
  signal tx_start : STD_LOGIC;
  signal uart_rdr : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal uart_v1_0_S00_AXI_inst_n_1 : STD_LOGIC;
  signal uart_v1_0_S00_AXI_inst_n_10 : STD_LOGIC;
  signal uart_v1_0_S00_AXI_inst_n_11 : STD_LOGIC;
  signal uart_v1_0_S00_AXI_inst_n_12 : STD_LOGIC;
  signal uart_v1_0_S00_AXI_inst_n_13 : STD_LOGIC;
  signal uart_v1_0_S00_AXI_inst_n_14 : STD_LOGIC;
  signal uart_v1_0_S00_AXI_inst_n_15 : STD_LOGIC;
  signal uart_v1_0_S00_AXI_inst_n_8 : STD_LOGIC;
  signal uart_v1_0_S00_AXI_inst_n_9 : STD_LOGIC;
begin
u_uart: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart
     port map (
      D(7 downto 0) => uart_rdr(7 downto 0),
      SR(0) => uart_v1_0_S00_AXI_inst_n_1,
      rx => rx,
      rx_done => rx_done,
      s00_axi_aclk => s00_axi_aclk,
      tx => tx,
      tx_busy_r => tx_busy_r,
      \tx_data_r_reg[7]\(7) => uart_v1_0_S00_AXI_inst_n_8,
      \tx_data_r_reg[7]\(6) => uart_v1_0_S00_AXI_inst_n_9,
      \tx_data_r_reg[7]\(5) => uart_v1_0_S00_AXI_inst_n_10,
      \tx_data_r_reg[7]\(4) => uart_v1_0_S00_AXI_inst_n_11,
      \tx_data_r_reg[7]\(3) => uart_v1_0_S00_AXI_inst_n_12,
      \tx_data_r_reg[7]\(2) => uart_v1_0_S00_AXI_inst_n_13,
      \tx_data_r_reg[7]\(1) => uart_v1_0_S00_AXI_inst_n_14,
      \tx_data_r_reg[7]\(0) => uart_v1_0_S00_AXI_inst_n_15,
      tx_start => tx_start
    );
uart_v1_0_S00_AXI_inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_v1_0_S00_AXI
     port map (
      D(7 downto 0) => uart_rdr(7 downto 0),
      E(0) => rx_done,
      SR(0) => uart_v1_0_S00_AXI_inst_n_1,
      axi_arready_reg_0 => s00_axi_arready,
      axi_awready_reg_0 => s00_axi_awready,
      axi_rvalid_reg_0 => axi_rvalid_reg,
      axi_wready_reg_0 => s00_axi_wready,
      intr => intr,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(1 downto 0) => s00_axi_araddr(1 downto 0),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(1 downto 0) => s00_axi_awaddr(1 downto 0),
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(31 downto 0) => s00_axi_rdata(31 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_wdata(31 downto 0) => s00_axi_wdata(31 downto 0),
      s00_axi_wvalid => s00_axi_wvalid,
      tx_busy_r => tx_busy_r,
      tx_start => tx_start,
      \uart_tdr_reg[7]_0\(7) => uart_v1_0_S00_AXI_inst_n_8,
      \uart_tdr_reg[7]_0\(6) => uart_v1_0_S00_AXI_inst_n_9,
      \uart_tdr_reg[7]_0\(5) => uart_v1_0_S00_AXI_inst_n_10,
      \uart_tdr_reg[7]_0\(4) => uart_v1_0_S00_AXI_inst_n_11,
      \uart_tdr_reg[7]_0\(3) => uart_v1_0_S00_AXI_inst_n_12,
      \uart_tdr_reg[7]_0\(2) => uart_v1_0_S00_AXI_inst_n_13,
      \uart_tdr_reg[7]_0\(1) => uart_v1_0_S00_AXI_inst_n_14,
      \uart_tdr_reg[7]_0\(0) => uart_v1_0_S00_AXI_inst_n_15
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    rx : in STD_LOGIC;
    tx : out STD_LOGIC;
    intr : out STD_LOGIC;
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
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "design_1_uart_1_0,uart_v1_0,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "uart_v1_0,Vivado 2020.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  signal \<const0>\ : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of intr : signal is "xilinx.com:signal:interrupt:1.0 intr INTERRUPT";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of intr : signal is "XIL_INTERFACENAME intr, SENSITIVITY LEVEL_HIGH, PortWidth 1";
  attribute X_INTERFACE_INFO of s00_axi_aclk : signal is "xilinx.com:signal:clock:1.0 S00_AXI_CLK CLK";
  attribute X_INTERFACE_PARAMETER of s00_axi_aclk : signal is "XIL_INTERFACENAME S00_AXI_CLK, ASSOCIATED_BUSIF S00_AXI, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_clk_wiz_1_0_clk_out1, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 S00_AXI_RST RST";
  attribute X_INTERFACE_PARAMETER of s00_axi_aresetn : signal is "XIL_INTERFACENAME S00_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axi_arready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY";
  attribute X_INTERFACE_INFO of s00_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID";
  attribute X_INTERFACE_INFO of s00_axi_awready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY";
  attribute X_INTERFACE_INFO of s00_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID";
  attribute X_INTERFACE_INFO of s00_axi_bready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BREADY";
  attribute X_INTERFACE_INFO of s00_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BVALID";
  attribute X_INTERFACE_INFO of s00_axi_rready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RREADY";
  attribute X_INTERFACE_PARAMETER of s00_axi_rready : signal is "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 4, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 4, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_clk_wiz_1_0_clk_out1, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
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
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_uart_v1_0
     port map (
      axi_rvalid_reg => s00_axi_rvalid,
      intr => intr,
      rx => rx,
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
      s00_axi_wdata(31 downto 0) => s00_axi_wdata(31 downto 0),
      s00_axi_wready => s00_axi_wready,
      s00_axi_wvalid => s00_axi_wvalid,
      tx => tx
    );
end STRUCTURE;
