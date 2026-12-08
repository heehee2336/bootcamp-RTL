/*
 * button.h
 *   AXI GPIO button driver (edge detect + debounce)
 */

#ifndef SRC_DRIVER_BUTTON_BUTTON_H_
#define SRC_DRIVER_BUTTON_BUTTON_H_

#include <stdint.h>
#include "xgpio.h"

/* Basys3 button bit position on axi_gpio_0 (btn_tri_i) */
#define BTN_U   0
#define BTN_L   1
#define BTN_R   2
#define BTN_D   3

typedef enum {
    NO_ACT,
    ACT_PUSH,
    ACT_RELEASE,
} button_state_t;

enum { RELEASED = 0, PUSHED = 1 };

typedef struct {
    XGpio   *GPIOx;
    uint16_t GPIO_Pin;
    int      prevState;
} button_t;

int            GPIO_BTN_Init(XGpio *gpiox, uint16_t device_id);
void           button_init(button_t *btn, XGpio *gpiox, uint16_t GPIO_Pin);
button_state_t button_getState(button_t *btn);

#endif /* SRC_DRIVER_BUTTON_BUTTON_H_ */
