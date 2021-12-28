/********************************** (C) COPYRIGHT *******************************
* File Name          : main.c
* Author             : WCH
* Version            : V1.0.0
* Date               : 2020/04/30
* Description        : Main program body.
*******************************************************************************/
#include "debug.h"
#include "lcd.h"
#include "ov.h"

/*
 *@Note
  DVP²Ù×÷OV2640ÉãÏñÍ·ÊÓÆµÄ£Ê½ÔÚLCDÏÔÊ¾Í¼ÏñÀý³Ì£º
  DVP¡ª¡ªPIN£º
    D10¡ª¡ªPD6
    D11¡ª¡ªPD2
    D8¡ª¡ªPC10
    D9¡ª¡ªPC12
    DPWDN¡ª¡ªPC3
    DPCLK¡ª¡ªPA6
    D7¡ª¡ªPB9
    D6¡ª¡ªPB8
    D5¡ª¡ªPB6
    D4¡ª¡ªPC11
    D3¡ª¡ªPC9
    D2¡ª¡ªPC8
    D1¡ª¡ªPA10
    D0¡ª¡ªPA9
    RESET¡ª¡ªPC13
    SDA¡ª¡ªPB11
    HERF¡ª¡ªPA4
    SDCLK¡ª¡ªPB10
    SYNC¡ª¡ªPA5
  LCD¡ª¡ªPIN£º
    PD11¡ª¡ªFSMC_A16
    PD12¡ª¡ªFSMC_A17
    PD5 ¡ª¡ªFSMC_NEW
    PD4 ¡ª¡ªFSMC_NOE
    PA15¡ª¡ªLCDRST#
    PD14¡ª¡ªFSMC_D0
    PD15¡ª¡ªFSMC_D1
    PD0 ¡ª¡ªFSMC_D2
    PD1 ¡ª¡ªFSMC_D3
    PE7 ¡ª¡ªFSMC_D4
    PE8 ¡ª¡ªFSMC_D5
    PE9 ¡ª¡ªFSMC_D6
    PE10¡ª¡ªFSMC_D7
    PE11¡ª¡ªFSMC_D8
    PE12¡ª¡ªFSMC_D9
    PE13¡ª¡ªFSMC_D10
    PE14¡ª¡ªFSMC_D11
    PE15¡ª¡ªFSMC_D12
    PD8 ¡ª¡ªFSMC_D13
    PD9 ¡ª¡ªFSMC_D14
    PD10¡ª¡ªFSMC_D15
    PB14¡ª¡ªIO_BLCTR
    PA8 ¡ª¡ªIO_MISO_NC
    PB3 ¡ª¡ªIO_MOSI_SDA
    PB15¡ª¡ªIO_TKINT
    PC13¡ª¡ªIO_BUSY_NC
    PC0 ¡ª¡ªIO_TKRST#
    PB4 ¡ª¡ªIO_CLK
    ×¢£ºÊ¹ÓÃUART2(PA2)´®¿ÚÊä³ö£¬½«debug.hÖÐ #define DEBUG   DEBUG_UART2,
    UART1(PA9)±»DVPÕ¼ÓÃ
 */

/* DVP Work Mode */
#define RGB565_MODE   0
/* DVP Work Mode Selection */
#define DVP_Work_Mode    RGB565_MODE

UINT32  JPEG_DVPDMAaddr0 = 0x20005000;
UINT32  JPEG_DVPDMAaddr1 = 0x20005000 + OV2640_JPEG_WIDTH;

UINT32  RGB565_DVPDMAaddr0 = 0x2000A000;
UINT32  RGB565_DVPDMAaddr1 = 0x2000A000 + RGB565_COL_NUM*2;


volatile UINT32 frame_cnt = 0;
volatile UINT32 addr_cnt = 0;
volatile UINT32 href_cnt = 0;

void DVP_IRQHandler (void) __attribute__((interrupt("WCH-Interrupt-fast")));

/*******************************************************************************
* Function Name  : LCD_Reset_GPIO_Init
* Description    : Init LCD reset GPIO.
* Input          : None
* Return         : None
*******************************************************************************/
void LCD_Reset_GPIO_Init(void)
{
    GPIO_InitTypeDef  GPIO_InitStructure;

    RCC_APB2PeriphClockCmd(RCC_APB2Periph_GPIOD, ENABLE);

    GPIO_InitStructure.GPIO_Pin = GPIO_Pin_13;
    GPIO_InitStructure.GPIO_Mode = GPIO_Mode_Out_PP;
    GPIO_InitStructure.GPIO_Speed = GPIO_Speed_50MHz;
    GPIO_Init(GPIOD, &GPIO_InitStructure);
    GPIO_SetBits(GPIOD,GPIO_Pin_13);
}

/*******************************************************************************
* Function Name  : DMA_SRAMLCD_Init
* Description    : Init SRAMLCD DMA
* Input          : ddr: DVP data memory base addr.
* Return         : None
*******************************************************************************/
void DMA_SRAMLCD_Init(u32 ddr)
{
    DMA_InitTypeDef DMA_InitStructure;

    RCC_AHBPeriphClockCmd(RCC_AHBPeriph_DMA2, ENABLE);

    DMA_DeInit(DMA2_Channel5);

    DMA_InitStructure.DMA_PeripheralBaseAddr = ddr;
    DMA_InitStructure.DMA_MemoryBaseAddr = (u32)LCD_DATA;
    DMA_InitStructure.DMA_DIR = DMA_DIR_PeripheralSRC;
    DMA_InitStructure.DMA_BufferSize = 0;
    DMA_InitStructure.DMA_PeripheralInc = DMA_PeripheralInc_Enable;
    DMA_InitStructure.DMA_MemoryInc = DMA_MemoryInc_Disable;
    DMA_InitStructure.DMA_PeripheralDataSize = DMA_PeripheralDataSize_Byte;
    DMA_InitStructure.DMA_MemoryDataSize = DMA_MemoryDataSize_Byte;
    DMA_InitStructure.DMA_Mode = DMA_Mode_Normal;
    DMA_InitStructure.DMA_Priority = DMA_Priority_Medium;
    DMA_InitStructure.DMA_M2M = DMA_M2M_Enable;
    DMA_Init(DMA2_Channel5, &DMA_InitStructure);
}

/*******************************************************************************
* Function Name  : DMA_SRAMLCD_Enable
* Description    : Enable SRAMLCD DMA transmission
* Input          : None
* Return         : None
*******************************************************************************/
void DMA_SRAMLCD_Enable(void)
{
    DMA_Cmd(DMA2_Channel5, DISABLE );
    DMA_SetCurrDataCounter(DMA2_Channel5,LCD_W);
    DMA_Cmd(DMA2_Channel5, ENABLE);
}

/*******************************************************************************
* Function Name  : DVP_Init
* Description    : Init DVP
* Input          : None
* Return         : None
*******************************************************************************/
void DVP_Init(void)
{
    NVIC_InitTypeDef NVIC_InitStructure;

    RCC_AHBPeriphClockCmd(RCC_AHBPeriph_DVP, ENABLE);

    DVP->CR0 &= ~RB_DVP_MSK_DAT_MOD;

#if (DVP_Work_Mode == RGB565_MODE)
    /* VSYNC¡¢HSYNC:High level active */
    DVP->CR0 |= RB_DVP_D10_MOD | RB_DVP_V_POLAR;
    DVP->CR1 &= ~((RB_DVP_ALL_CLR)| RB_DVP_RCV_CLR);
    DVP->ROW_NUM = RGB565_ROW_NUM;               // rows
    DVP->COL_NUM = RGB565_COL_NUM*2;               // cols

    DVP->DMA_BUF0 = RGB565_DVPDMAaddr0;      //DMA addr0
    DVP->DMA_BUF1 = RGB565_DVPDMAaddr1;      //DMA addr1

#endif

    /* Set frame capture rate */
    DVP->CR1 &= ~RB_DVP_FCRC;
    DVP->CR1 |= DVP_RATE_100P;  //100%

    //Interupt Enable
    DVP->IER |= RB_DVP_IE_STP_FRM;
    DVP->IER |= RB_DVP_IE_FIFO_OV;
    DVP->IER |= RB_DVP_IE_FRM_DONE;
    DVP->IER |= RB_DVP_IE_ROW_DONE;
    DVP->IER |= RB_DVP_IE_STR_FRM;

    NVIC_InitStructure.NVIC_IRQChannel = DVP_IRQn;
    NVIC_InitStructure.NVIC_IRQChannelPreemptionPriority = 0;
    NVIC_InitStructure.NVIC_IRQChannelSubPriority = 0;
    NVIC_InitStructure.NVIC_IRQChannelCmd = ENABLE;
    NVIC_Init(&NVIC_InitStructure);

    DVP->CR1 |= RB_DVP_DMA_EN;  //enable DMA
    DVP->CR0 |= RB_DVP_ENABLE;  //enable DVP
}

u32 DVP_ROW_cnt=0;

/*******************************************************************************
* Function Name  : DVP_IRQHandler
* Description    : This function handles DVP exception.
* Input          : None
* Return         : None
*******************************************************************************/
void DVP_IRQHandler(void)
{

    if (DVP->IFR & RB_DVP_IF_ROW_DONE)
    {
        /* Write 0 clear 0 */
        DVP->IFR &= ~RB_DVP_IF_ROW_DONE;  //clear Interrupt

#if (DVP_Work_Mode == RGB565_MODE)
        if (addr_cnt%2)     //buf1 done
        {
            addr_cnt++;
            //Send DVP data to LCD

            DMA_Cmd(DMA2_Channel5, DISABLE );

            for (u16 i = 0;i < RGB565_COL_NUM; ++i) {
                *(u8 *)(RGB565_DVPDMAaddr0+i)=(u8)(*(u16 *)(RGB565_DVPDMAaddr0+i*2)>>2);
            }
            DMA_SetCurrDataCounter(DMA2_Channel5,RGB565_COL_NUM);
            DMA2_Channel5->PADDR = RGB565_DVPDMAaddr0;
            DMA_Cmd(DMA2_Channel5, ENABLE);

        }
        else                //buf0 done
        {
            addr_cnt++;
            //Send DVP data to LCD

            DMA_Cmd(DMA2_Channel5, DISABLE );

            for (u16 i = 0;i < RGB565_COL_NUM; ++i) {
                *(u8 *)(RGB565_DVPDMAaddr1+i)=(u8)(*(u16 *)(RGB565_DVPDMAaddr1+i*2)>>2);
            }
            DMA_SetCurrDataCounter(DMA2_Channel5,RGB565_COL_NUM);
            DMA2_Channel5->PADDR = RGB565_DVPDMAaddr1;
            DMA_Cmd(DMA2_Channel5, ENABLE);
        }

        href_cnt++;

#endif

    }

    if (DVP->IFR & RB_DVP_IF_FRM_DONE)
    {
        DVP->IFR &= ~RB_DVP_IF_FRM_DONE;  //clear Interrupt

#if (DVP_Work_Mode == RGB565_MODE)

        addr_cnt = 0;
        href_cnt = 0;

#endif

    }

    if (DVP->IFR & RB_DVP_IF_STR_FRM)
    {
        DVP->IFR &= ~RB_DVP_IF_STR_FRM;

        frame_cnt++;
    }

    if (DVP->IFR & RB_DVP_IF_STP_FRM)
    {
        DVP->IFR &= ~RB_DVP_IF_STP_FRM;

    }

    if (DVP->IFR & RB_DVP_IF_FIFO_OV)
    {
        DVP->IFR &= ~RB_DVP_IF_FIFO_OV;

        printf("FIFO OV\r\n");
    }

}


/*******************************************************************************
* Function Name  : main
* Description    : Main program.
* Input          : None PA2 - UART2
* Return         : None
*******************************************************************************/
int main(void)
{
    NVIC_PriorityGroupConfig(NVIC_PriorityGroup_4);
	Delay_Init();
	USART_Printf_Init(115200);
	printf("SystemClk:%d\r\n",SystemCoreClock);

    /* LCD reset */
	LCD_Reset_GPIO_Init();
	GPIO_ResetBits(GPIOD,GPIO_Pin_13);
    Delay_Ms(100);
    GPIO_SetBits(GPIOD,GPIO_Pin_13);
    lcd_init();

    printf("width:%02d height:%02d \n", LCD_W, LCD_H);
    lcd_clear(BLACK);
    lcd_show_string(60, 10, 32, "DVP_TEST");

    while(OV2640_Init())
    {
        lcd_set_color(BLACK, RED);
        lcd_show_string(10, 50, 16, "Camera Err");
        Delay_Ms(500);
        lcd_show_string(10, 50, 16, "          ");
    }

    lcd_address_set(0,80,239,239);
    printf("Camera Suc\r\n");


    Delay_Ms(1000);

    RGB565_Mode_Init();
    Delay_Ms(1000);

#if (DVP_Work_Mode == RGB565_MODE)
    printf("RGB565_MODE\r\n");

#endif

    DMA_SRAMLCD_Init((u32)RGB565_DVPDMAaddr0);  //DMA2
    DVP_Init();


    while(1);
}



