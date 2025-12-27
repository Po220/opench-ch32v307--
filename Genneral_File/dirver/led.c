#include "led.h"

// LED引脚初始化（封装GPIO配置逻辑）
void LED_Init(void)
{
    GPIO_InitTypeDef GPIO_InitStruct = {0};
    // 使能GPIOE时钟
    RCC_APB2PeriphClockCmd(RCC_APB2Periph_GPIOE, ENABLE);

    // 配置PE11为推挽输出
    GPIO_InitStruct.GPIO_Pin = LED1_PIN;
    GPIO_InitStruct.GPIO_Mode = GPIO_Mode_Out_PP;
    GPIO_InitStruct.GPIO_Speed = GPIO_Speed_50MHz;
    GPIO_Init(LED1_PORT, &GPIO_InitStruct);

    LED1_Off(); // 初始化后默认熄灭
}

// 点亮LED1
void LED1_On(void)
{
    GPIO_SetBits(LED1_PORT, LED1_PIN);
}

// 熄灭LED1
void LED1_Off(void)
{
    GPIO_ResetBits(LED1_PORT, LED1_PIN);
}

// 翻转LED1电平
void LED1_Toggle(void)
{
    GPIO_WriteBit(LED1_PORT, LED1_PIN, 
                  (BitAction)(1 - GPIO_ReadOutputDataBit(LED1_PORT, LED1_PIN)));
}