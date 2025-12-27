#include "usb_cdc.h"
#include "ch32v30x_usbfs_device.h"
#include "debug.h"

// 外部依赖（从原代码中继承）
extern u16 TX_Count;
extern u8 USBFS_EP3_Buf[];
// 注意：必须和ch32v30x_usbfs_device.h里的声明完全一样！
extern volatile u8 USBFS_Endp_Busy[];
extern volatile u8 USBFS_DevEnumStatus;

// 私有函数声明（仅模块内部使用）
static u8 My_USB_TX(u8 *data, u16 len);

/*********************************************************************
 * @fn      USB_CDC_Init
 *
 * @brief   USB-CDC初始化（封装原代码中的USB初始化逻辑）
 *
 * @return  none
 */
void USB_CDC_Init(void)
{
    // 原代码中的USB初始化逻辑
    USBFS_RCC_Init();
    USBFS_Device_Init(ENABLE);
    
    // 打印初始化信息（可选，方便调试）
    printf("USB-CDC Module Init Success\r\n");
}

/*********************************************************************
 * @fn      USB_CDC_SendData
 *
 * @brief   封装的USB-CDC发送函数
 *
 * @param   data - 要发送的数据缓冲区
 * @param   len  - 数据长度（最大64字节）
 *
 * @return  0-发送成功，1-发送失败
 */
u8 USB_CDC_SendData(u8 *data, u16 len)
{
    // 校验长度（USB FS端点最大包长64字节）
    if(len > 64)
    {
        printf("USB Send Data Len Overflow! Max 64\r\n");
        return 1;
    }
    
    // 调用原发送逻辑
    return My_USB_TX(data, len);
}

/*********************************************************************
 * @fn      USB_CDC_CheckEnumStatus
 *
 * @brief   检查USB是否枚举完成
 *
 * @return  1-枚举完成，0-未枚举
 */
u8 USB_CDC_CheckEnumStatus(void)
{
    return USBFS_DevEnumStatus;
}

/*********************************************************************
 * @fn      My_USB_TX
 *
 * @brief   原发送逻辑（改为模块内私有函数，外部不可见）
 *
 * @param   data - 发送数据
 * @param   len  - 数据长度
 *
 * @return  0-成功，1-失败
 */
static u8 My_USB_TX(u8 *data, u16 len)
{
    if(USBFS_Endp_Busy[DEF_UEP3] == 0) // 端点3空闲
    {
        // 复制数据到USB端点缓冲区
        memcpy(USBFS_EP3_Buf, data, len);
        // 设置发送长度
        USBOTG_FS->UEP3_TX_LEN = len;
        // 设置响应为ACK，触发发送
        USBOTG_FS->UEP3_TX_CTRL = (USBOTG_FS->UEP3_TX_CTRL & ~USBFS_UEP_T_RES_MASK) | USBFS_UEP_T_RES_ACK;
        // 标记端点忙
        USBFS_Endp_Busy[DEF_UEP3] = 1;
        return 0; // 发送成功
    }
    return 1; // USB忙，发送失败
}