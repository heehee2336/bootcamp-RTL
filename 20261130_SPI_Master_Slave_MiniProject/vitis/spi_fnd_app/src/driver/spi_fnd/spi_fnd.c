/*
 * spi_fnd.c
 */

#include "spi_fnd.h"

#define SPI_FND_TIMEOUT_CNT  100000u

/* set SPI clock : SCLK = 100MHz / (2 * (clk_div + 1)) */
void SPI_FND_SetClkDiv(uint8_t clk_div)
{
    SPI_FND->BRR = clk_div;
}

/* send 1 byte to spi_fnd_controller (shown on FND) */
int SPI_FND_Write(uint8_t data)
{
    uint32_t timeout;

    /* 1. wait until previous transfer is finished */
    timeout = SPI_FND_TIMEOUT_CNT;
    while (SPI_FND->SR & SPI_FND_SR_BUSY) {
        if (--timeout == 0) return SPI_FND_TIMEOUT;
    }

    /* 2. write TDR -> SPI start (done bit is cleared by HW) */
    SPI_FND->TDR = data;

    /* 3. wait for done */
    timeout = SPI_FND_TIMEOUT_CNT;
    while (!(SPI_FND->SR & SPI_FND_SR_DONE)) {
        if (--timeout == 0) return SPI_FND_TIMEOUT;
    }
    return SPI_FND_OK;
}
