/*
 * button.c
 */

#include "button.h"
#include "sleep.h"

#define BTN_CH          1
#define DEBOUNCE_US     20000   /* 20ms */

/* initialize AXI GPIO for buttons (all input) - call once */
int GPIO_BTN_Init(XGpio *gpiox, uint16_t device_id)
{
    int status = XGpio_Initialize(gpiox, device_id);
    if (status != XST_SUCCESS) return status;
    XGpio_SetDataDirection(gpiox, BTN_CH, 0xF);   /* 1 : input */
    return XST_SUCCESS;
}

void button_init(button_t *btn, XGpio *gpiox, uint16_t GPIO_Pin)
{
    btn->GPIOx     = gpiox;
    btn->GPIO_Pin  = GPIO_Pin;
    btn->prevState = RELEASED;
}

static int button_read(button_t *btn)
{
    return (XGpio_DiscreteRead(btn->GPIOx, BTN_CH) & (1u << btn->GPIO_Pin)) ? PUSHED : RELEASED;
}

button_state_t button_getState(button_t *btn)
{
    int curState = button_read(btn);

    if ((btn->prevState == RELEASED) && (curState == PUSHED)) {
        usleep(DEBOUNCE_US);                       /* debounce */
        if (button_read(btn) != PUSHED) return NO_ACT;
        btn->prevState = PUSHED;
        return ACT_PUSH;
    }
    else if ((btn->prevState == PUSHED) && (curState == RELEASED)) {
        usleep(DEBOUNCE_US);                       /* debounce */
        if (button_read(btn) != RELEASED) return NO_ACT;
        btn->prevState = RELEASED;
        return ACT_RELEASE;
    }
    return NO_ACT;
}
