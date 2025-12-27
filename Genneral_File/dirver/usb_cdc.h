#ifndef USB_CDC_H
#define USB_CDC_H

#include "ch32v30x.h"

// USB-CDC初始化函数（外部调用）
void USB_CDC_Init(void);

// USB-CDC发送数据函数（外部调用）
// 参数：data-要发送的数据，len-数据长度（最大64字节）
// 返回：0-发送成功，1-USB忙/发送失败
u8 USB_CDC_SendData(u8 *data, u16 len);

// 检查USB是否枚举完成（外部调用）
u8 USB_CDC_CheckEnumStatus(void);

#endif