/*
 * spi_fnd.h
 *   axi_spi_fnd_ip (AXI4-Lite + SPI Master) driver
 *
 *   Register map
 *     0x0 SR  (R)  [0] busy, [1] done
 *     0x4 TDR (W)  [7:0] tx data  -> write starts SPI transfer
 *     0x8 RDR (R)  [7:0] rx data
 *     0xC BRR (RW) [7:0] clk_div : SCLK = 100MHz / (2 * (clk_div + 1))
 *                  reset value 49 -> 1MHz (safe for board-to-board jumper wire)
 */

#ifndef SRC_DRIVER_SPI_FND_SPI_FND_H_
#define SRC_DRIVER_SPI_FND_SPI_FND_H_

#include <stdint.h>
#include "xparameters.h"

typedef struct {
    volatile uint32_t SR;
    volatile uint32_t TDR;
    volatile uint32_t RDR;
    volatile uint32_t BRR;
} SPI_FND_TypeDef;

#define SPI_FND_BASEADDR    XPAR_AXI_SPI_FND_IP_0_S00_AXI_BASEADDR
#define SPI_FND             ((SPI_FND_TypeDef *)SPI_FND_BASEADDR)

#define SPI_FND_SR_BUSY     (1u << 0)
#define SPI_FND_SR_DONE     (1u << 1)

/* BRR value for SCLK (100MHz AXI clock) */
#define SPI_FND_SCLK_1MHZ   49u
#define SPI_FND_SCLK_500KHZ 99u
#define SPI_FND_SCLK_200KHZ 249u

#define SPI_FND_OK          0
#define SPI_FND_TIMEOUT     (-1)

void SPI_FND_SetClkDiv(uint8_t clk_div);
int  SPI_FND_Write(uint8_t data);

#endif /* SRC_DRIVER_SPI_FND_SPI_FND_H_ */
