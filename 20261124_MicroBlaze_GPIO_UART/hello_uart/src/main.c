
#include "xil_printf.h"
#include "xparameters.h"
#include "sleep.h"
#include "xgpio.h"
#include <stdint.h>

#define GPIO_FND_DEV_ID XPAR_AXI_GPIO_0_DEVICE_ID
#define GPIO_LED_DEV_ID XPAR_AXI_GPIO_1_DEVICE_ID
#define GPIO_BTN_DEV_ID XPAR_AXI_GPIO_2_DEVICE_ID
#define GPIO_SW_DEV_ID XPAR_AXI_GPIO_3_DEVICE_ID

XGpio GPIO_LED;
XGpio GPIO_SW;
XGpio GPIO_BTN;

typedef struct {
    uint32_t SR;
    uint32_t TDR;
    uint32_t RDR;
    uint32_t CR;
}UART_TypeDef;

#define UART_BASEADDR 	XPAR_UART_0_S00_AXI_BASEADDR
#define UART0 			((UART_TypeDef *)UART_BASEADDR)

int main()
{
	uint16_t sw_data;
	// 1. AXI GPIO CHOGIHWA
	XGpio_Initialize(&GPIO_LED, GPIO_LED_DEV_ID);
	XGpio_Initialize(&GPIO_SW, GPIO_SW_DEV_ID);
	// 2. INOUTPUT DIRECTION SETTING
	XGpio_SetDataDirection(&GPIO_LED,1,0x0000); // 0 : OUTPUT mode , 1 : INPUT mode
	XGpio_SetDataDirection(&GPIO_SW, 1, 0xffff);
//
//	while (1)
//   {
//		sw_data = XGpio_DiscreteRead(&GPIO_SW, 1);
//		XGpio_DiscreteWrite(&GPIO_SW, 1, sw_data);
////		XGpio_DiscreteWrite(&GPIO_LED, 1, 0xffff);
////		//sleep(1); // sec
////		usleep(200000); // micro sec
////		XGpio_DiscreteWrite(&GPIO_LED, 1, 0x0000);
////		//sleep(1);
////		usleep(200000);
//   }
//

	while (UART0->SR & (1<<0));
	UART0->TDR = tx_data;
	if (tx_data == 'z') tx_data = 'a';
	else tx_data++;

	while (UART0->SR & (1<<1));
	rx_data = (uint8_t)UART0->RDR;
	xil_printf("received %c \n\r", rx_data);

	sleep(1);
   return 0;
}
