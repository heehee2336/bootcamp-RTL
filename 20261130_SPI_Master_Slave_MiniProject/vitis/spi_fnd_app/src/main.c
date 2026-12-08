/*
 * main.c
 *   [Board 1] MicroBlaze -> axi_spi_fnd_ip (SPI Master) -> Pmod JA
 *        --jumper wire (SCLK, MOSI, MISO, SS_n, GND)-->
 *   [Board 2] spi_fnd_slave_top (SPI Slave + FND), Pmod JXADC
 *
 *   BTN L : count up
 *   BTN U : clear (0)
 *   BTN R : count down
 *
 *   SPI 1byte transfer -> FND range 0 ~ 255 (wrap around)
 */

#include <stdint.h>
#include "xparameters.h"
#include "xil_printf.h"
#include "sleep.h"
#include "xgpio.h"
#include "driver/button/button.h"
#include "driver/spi_fnd/spi_fnd.h"

#define GPIO_BTN_DEV_ID     XPAR_AXI_GPIO_0_DEVICE_ID

XGpio    GPIO_BTN;
button_t btnUp, btnClear, btnDown;



static void fnd_update(uint8_t num)
{
    if (SPI_FND_Write(num) != SPI_FND_OK) {
        xil_printf("SPI timeout!\r\n");
    }
    xil_printf("FND : %d\r\n", num);
}

int main()
{
    uint8_t counter = 0;
	xil_printf("HELLO\r\n");

    xil_printf("\r\n==== SPI FND Test (L:up  U:clear  R:down) ====\r\n");

    // 1. init
    SPI_FND_SetClkDiv(SPI_FND_SCLK_1MHZ);   // SCLK 1MHz (board-to-board)

    if (GPIO_BTN_Init(&GPIO_BTN, GPIO_BTN_DEV_ID) != XST_SUCCESS) {
        xil_printf("GPIO init failed\r\n");
        return -1;
    }
    button_init(&btnUp,    &GPIO_BTN, BTN_L);
    button_init(&btnClear, &GPIO_BTN, BTN_U);
    button_init(&btnDown,  &GPIO_BTN, BTN_R);

    fnd_update(counter);

    // 2. main loop
    while (1) {
        if (button_getState(&btnUp) == ACT_PUSH) {
            counter++;                      // 255 -> 0
            fnd_update(counter);
        }
        if (button_getState(&btnClear) == ACT_PUSH) {
            counter = 0;
            fnd_update(counter);
        }
        if (button_getState(&btnDown) == ACT_PUSH) {
            counter--;                      // 0 -> 255
            fnd_update(counter);
        }
        usleep(1000);                       // 1ms polling
    }
    return 0;
}
