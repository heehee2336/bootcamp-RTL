
#include <stdio.h>
#include <stdint.h>
#include "xil_printf.h"
#include "sleep.h"

typedef struct {
	uint32_t CR;
	uint32_t ODR;
	uint32_t IDR;
}GPIO_TypeDef;

#define GPIOA_BASEADDR	0x44a00000
#define GPIOB_BASEADDR	0x44a10000
#define GPIOC_BASEADDR	0x44a20000
#define GPIOD_BASEADDR	0x44a30000
#define GPIOE_BASEADDR	0x44a40000
#define GPIOA_CR		(*(uint32_t *)(GPIOA_BASEADDR + 0x00))
#define GPIOA_ODR		(*(uint32_t *)(GPIOA_BASEADDR + 0x04))
#define GPIOA_IDR		(*(uint32_t *)(GPIOA_BASEADDR + 0x08))

#define GPIOA			((GPIO_TypeDef *)GPIOA_BASEADDR)
#define GPIOB			((GPIO_TypeDef *)GPIOB_BASEADDR)
#define GPIOC			((GPIO_TypeDef *)GPIOC_BASEADDR)
#define GPIOD			((GPIO_TypeDef *)GPIOD_BASEADDR)
#define GPIOE			((GPIO_TypeDef *)GPIOE_BASEADDR)

int main()
{
    print("Hello World\n\r");
    print("Successfully ran Hello World application\n\r");

    //*(uint32_t *)(0x44a00000 + 0x00) = 0x0f;// CR, 4bit output mode;
    //GPIOA_CR = 0x0f;
    GPIOA->CR = 0x0f;
    GPIOB->CR = 0x0f;
    GPIOC->CR = 0x0f;
    GPIOD->CR = 0x0f;

    while(1)
    {
    	//GPIOA_ODR = 0x0f;
    	GPIOA->ODR = 0x0f;
    	GPIOB->ODR = 0x0f;
    	GPIOC->ODR = 0x0f;
    	GPIOD->ODR = 0x0f;
    	//*(uint32_t *)(0x44a00000 + 0x04) = 0x0f; // ODR 4bit set
    	//sleep(1);
    	usleep(200000);

    	//GPIOA_ODR = 0x00;
    	GPIOA->ODR = 0x00;
    	GPIOB->ODR = 0x00;
    	GPIOC->ODR = 0x00;
    	GPIOD->ODR = 0x00;
    	//*(uint32_t *)(0x44a00000 + 0x04) = 0x00; // ODR 4bit reset
    	//sleep(1);
    	usleep(200000);
    }

    return 0;
}


