#ifndef __LED_H
#define __LED_H

#include "ch32v30x.h"

// 定义LED1对应的引脚（PE11）
#define LED1_PORT    GPIOE
#define LED1_PIN     GPIO_Pin_11

// LED控制函数声明
void LED_Init(void);       // LED引脚初始化
void LED1_On(void);        // 点亮LED1
void LED1_Off(void);       // 熄灭LED1
void LED1_Toggle(void);    // 翻转LED1电平

#endif