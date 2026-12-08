# 20261130 SPI Master / Slave MiniProject

MicroBlaze(Board 1, SPI Master)가 버튼 입력으로 카운트한 값(0~255)을
SPI로 보내면, 다른 Basys3(Board 2, SPI Slave FND Controller)가 받아서 FND에 표시합니다.

```
[Board 1 : MCU (MicroBlaze)]                         [Board 2 : SPI FND Controller]
 MicroBlaze --AXI4-Lite--> axi_spi_fnd_ip              spi_fnd_slave_top
                           (S00_AXI + spi_master)       spi_slave -> fnd_controller -> 4-digit FND
                     Pmod JA1 SCLK  ───────────────────▶ JXADC1
                     Pmod JA2 MOSI  ───────────────────▶ JXADC2
                     Pmod JA3 MISO  ◀─────────────────── JXADC3
                     Pmod JA4 SS_n  ───────────────────▶ JXADC4
                     Pmod JA5 GND   ──────────────────── JXADC5 GND   ← 반드시 연결 (공통 GND)
```
연결도: `docs/basys3_연결도.png`

## 폴더 구조

| 폴더 | 내용 |
|---|---|
| `ip_repo/axi_spi_fnd_ip_1.0` | 커스텀 IP (AXI4-Lite 레지스터 + SPI Master). MicroBlaze BD에서 사용 |
| `rtl/spi_slave` | SPI Slave + FND Controller (`spi_fnd_slave_top` = Board 2 top) |
| `rtl/axi_sim` | MicroBlaze 없이 RTL로 검증하는 top (`axi_master` → `axi_spi_peripheral` → `spi_fnd_controller`) |
| `sim` | 테스트벤치 (`tb_axi_spi_fnd_top`, `tb_spi_fnd_controller`, `tb_axi_spi`) |
| `constraints` | `basys3_master.xdc`(Board 1), `basys3_master_loopback.xdc`(1보드 테스트용), `basys3_slave.xdc`(Board 2) |
| `scripts` | Vivado 프로젝트 생성/빌드 Tcl |
| `sw/src` | Vitis 애플리케이션 (main.c, button / spi_fnd 드라이버) |
| `docs` | 연결도, 발표 자료(pptx), 회로/파형 이미지 |
| `output` | 빌드 결과물 (.bit / .xsa / .elf) |
| `vivado` | Vivado 프로젝트 (스크립트로 생성됨) |
| `vitis` | Vitis workspace (스크립트로 생성됨) |

## 레지스터 맵 (axi_spi_fnd_ip)

| Offset | 이름 | 설명 |
|---|---|---|
| 0x0 | SR  (R)  | [0] busy, [1] done |
| 0x4 | TDR (W)  | [7:0] 송신 데이터, 쓰면 SPI 전송 시작 |
| 0x8 | RDR (R)  | [7:0] 수신 데이터 |
| 0xC | BRR (RW) | [7:0] clk_div, SCLK = 100MHz / (2·(clk_div+1)), **리셋값 49 → 1MHz** |

## 빌드 방법 (Vivado / Vitis 2020.2)

> 경로에 한글이 있으면 Vivado 2020.2가 실패합니다(`TclStackFree`, `Spawn failed`).
> 현재 폴더명은 영문이라 그대로 `vivado\` 아래에 빌드됩니다.
> (`scripts/common.tcl`은 경로에 한글이 있을 때만 `..61129_SPI_Master_Slave_miniproject_build`로 미러링해서 빌드)

```bat
cd /d D:\LeeSH\RTL61130_SPI_Master_Slave_MiniProject\scripts

:: Board 1 : MicroBlaze + SPI Master  (args: build_bit loopback)  -> output\spi_master_mb.bit / .xsa
vivado -mode batch -source create_master.tcl -tclargs 1 0
:: Board 2 : SPI Slave FND                                         -> output\spi_slave_fnd.bit
vivado -mode batch -source create_slave.tcl  -tclargs 1
:: (옵션) 1보드 루프백 테스트 : JA1~4 <-> JB1~4 점퍼, FND는 Board 1
vivado -mode batch -source create_master.tcl -tclargs 1 1
:: RTL 시뮬레이션 프로젝트
vivado -mode batch -source create_sim.tcl
:: Vitis : platform(design_1_wrapper) + app(spi_fnd_app), sw\src 복사 후 빌드 -> output\spi_fnd_app.elf
xsct create_vitis.tcl
```
GUI Tcl 콘솔에서는 `set build_bit 1; set loopback 0; source <scripts>/create_master.tcl`.

| 프로젝트 | 위치 |
|---|---|
| Board 1 Vivado | `vivado/spi_master_mb/spi_master_mb.xpr` |
| Board 2 Vivado | `vivado/spi_slave_fnd/spi_slave_fnd.xpr` |
| RTL 시뮬레이션 | `vivado/spi_rtl_sim/spi_rtl_sim.xpr` |
| Vitis workspace | `vitis/` (platform `design_1_wrapper`, app `spi_fnd_app`) |

> SW 수정은 `sw/src`(원본)에서 하고 `xsct create_vitis.tcl` 재실행, 또는 Vitis에서 `vitis/spi_fnd_app/src`를 직접 수정 후 `sw/src`에 반영.

## 실행 순서

1. Board 2에 `output/spi_slave_fnd.bit` 다운로드 → FND `0000` 표시
2. 두 보드를 위 표대로 점퍼 연결 (**GND 포함**)
3. Vitis에서 workspace `vitis/` 열기 → `spi_fnd_app` 우클릭 → Run As → Launch Hardware
   (Board 1에 `spi_master_mb.bit` + `spi_fnd_app.elf` 다운로드), UART 115200 터미널
4. 버튼 (Board 1) : **L** = +1, **R** = -1, **U** = 0, **C** = reset → Board 2 FND에 값 표시

## 연결 관련 수정 사항 (단일 보드 내부 연결 → 보드 간 Pmod 연결)

- **Board 1 BD**: `spi_fnd_controller`와 FND 포트를 제거하고 SPI 4선을 외부 포트(`spi_sclk/mosi/miso/ss_n`)로 Pmod JA에 할당.
- **Board 2 top 신규**: `rtl/spi_slave/spi_fnd_slave_top.v` (BTNC 리셋 동기화 + `spi_fnd_controller`), 입력은 Pmod JXADC(연결도대로 왼쪽 위 커넥터, JA 대체 핀은 XDC에 주석으로 포함).
- **SCLK 10MHz → 1MHz(기본)**: 기존에는 `clk_div`가 8'd4로 고정(10MHz)이라 점퍼선(Basys3 Pmod 직렬 200Ω 포함)으로는 여유가 적음.
  BRR(0xC) 레지스터를 실제 `clk_div`로 연결하고 리셋값을 49(1MHz)로 설정. SW에서 `SPI_FND_SetClkDiv()`로 변경 가능.
- **spi_slave MOSI 동기화**: SCLK/SS_n과 같은 2-FF 동기화를 MOSI에도 적용해, 다른 보드에서 들어오는 비동기 신호를 SCLK 상승 에지 샘플과 같은 시점에 래치.
- **XDC**: Slave 입력에 PULLUP(SS_n) / PULLDOWN(SCLK, MOSI) — 케이블이 빠져도 오동작 없음. 보드 간 비동기 포트는 `set_false_path`. Master 출력은 `SLEW SLOW`.
- **S00_AXI 버그 수정**: 조합 always 블록에서 `done_reg`를 구동해 다중 드라이버가 되던 부분 제거.

## 검증

- `tb_axi_spi_fnd_top` : BRR 리셋값 49, 1MHz로 123 전송, BRR=4(10MHz)로 45 전송, FND 디코드 → **ALL PASSED**
- `tb_spi_fnd_controller` : 123/255/7/90 수신 + 4자리 스캔 → **ALL PASSED**
- `tb_axi_spi` : IP 단독 AXI write/read
