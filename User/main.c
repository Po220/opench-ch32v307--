#include "debug.h"
#include "usb_cdc.h"
#include "led.h"
#include "lcd.h"
// 测试发送数据（你可根据需求修改）
u8 tx_buf[] = "0hello,world\r\n";

int main(void)
{
    u8 ret = 0;
    
    // 1. 系统基础初始化（保留原逻辑）
    SystemCoreClockUpdate();
    Delay_Init();
    USART_Printf_Init(115200);

    // 打印系统信息（保留原逻辑）
    printf("SystemClk:%d\r\n", SystemCoreClock);
    printf("ChipID:%08x\r\n", DBGMCU_GetCHIPID());
    printf("Simulate USB-CDC Device running on USBFS Controller\r\n");
    
    // 2. USB-CDC模块初始化（仅需一行调用）
    USB_CDC_Init();
    // 3. LED模块初始化
    LED_Init();
    // 4. LCD模块初始化
    lcd_fsmc_init();
    lcd_init();
    lcd_show_num(10, 20, 1234, 4, 16);
    while(1)
    {
        // ---------------------- USB-CDC功能（极简调用） ----------------------
        if(USB_CDC_CheckEnumStatus()) // USB枚举完成
        {
            // 发送测试数据（你可自定义发送条件/数据）
            ret = USB_CDC_SendData(tx_buf, sizeof(tx_buf));
            if(ret == 0)
            {
                tx_buf[0]++; // 数字自增（原逻辑保留，可选）
                if(tx_buf[0] == '9') tx_buf[0] = '1';
            }
            
            // 可选：重新开始接收（原逻辑保留，如需关闭可注释）
            USBOTG_FS->UEP2_RX_CTRL = (USBOTG_FS->UEP2_RX_CTRL & ~USBFS_UEP_R_RES_MASK) | USBFS_UEP_R_RES_ACK;
            
            Delay_Ms(1); // 防止数据刷屏（可选）
        }
        
        // ---------------------- 你的其他功能（完全独立，不影响USB） ----------------------
        // 示例：添加LED闪烁功能
        // LED_Toggle(); 
        // Delay_Ms(500);
        
        // 示例：添加按键检测功能
        // if(Key_Scan())
        // {
        //     USB_CDC_SendData((u8*)"Key Pressed!\r\n", 12); // 按键触发USB发送
        // }
    }
}