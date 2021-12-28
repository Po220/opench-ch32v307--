/********************************************************************************
 * 本样例实现从8388采集1S的录音数据，通过串口发送出来，接收数据在PC上通过对WAV头数据构建可以生成wav音频
 * 8388配置为8K,飞利浦格式、双通道采样，采样时left data = left ADC, right data = left ，16位数据格式。
 * 307配置I2S2接收8388数据，DMA
 * 307串口配置为串口2，DMA传输
*******************************************************************************/


#include "debug.h"
#include "es8388.h"

/* Global Variable */

#define  Len    16384  //在SRAM中以16位形式存放数据长度。8K采样率，双通道，1s数据32KB

u16 * RxData  = (u16 *)0x20005000; //数据存放的首地址

//串口DMA传输8388采集的数据
void DMA_INIT(void)
{
    DMA_InitTypeDef DMA_InitStructure;
  RCC_AHBPeriphClockCmd(RCC_AHBPeriph_DMA1, ENABLE);

  DMA_DeInit(DMA1_Channel7);
  DMA_InitStructure.DMA_PeripheralBaseAddr = (u32)(&USART2->DATAR);  /* USART2->DATAR:0x40004404 */
  DMA_InitStructure.DMA_MemoryBaseAddr = (u32)RxData;
  DMA_InitStructure.DMA_DIR = DMA_DIR_PeripheralDST;
  DMA_InitStructure.DMA_BufferSize = Len*2;   //串口发送8位数据，传输量是存储长度两倍
  DMA_InitStructure.DMA_PeripheralInc = DMA_PeripheralInc_Disable;
  DMA_InitStructure.DMA_MemoryInc = DMA_MemoryInc_Enable;
  DMA_InitStructure.DMA_PeripheralDataSize = DMA_PeripheralDataSize_Byte;
  DMA_InitStructure.DMA_MemoryDataSize = DMA_MemoryDataSize_Byte;
  DMA_InitStructure.DMA_Mode = DMA_Mode_Normal;
  DMA_InitStructure.DMA_Priority = DMA_Priority_VeryHigh;
  DMA_InitStructure.DMA_M2M = DMA_M2M_Disable;
  DMA_Init(DMA1_Channel7, &DMA_InitStructure);

}

/*******************************************************************************
* Function Name  : I2S2_Init
* Description    : Init I2S2
* Input          : None
* Return         : None
*******************************************************************************/
void I2S2_Init(void)
{
    GPIO_InitTypeDef GPIO_InitStructure;
    I2S_InitTypeDef  I2S_InitStructure;

    RCC_APB1PeriphClockCmd(RCC_APB1Periph_SPI2, ENABLE);
    RCC_APB2PeriphClockCmd(RCC_APB2Periph_GPIOB | RCC_APB2Periph_GPIOC, ENABLE);

    GPIO_InitStructure.GPIO_Pin = GPIO_Pin_12 | GPIO_Pin_13;
    GPIO_InitStructure.GPIO_Mode = GPIO_Mode_AF_PP;
    GPIO_InitStructure.GPIO_Speed = GPIO_Speed_50MHz;
    GPIO_Init(GPIOB, &GPIO_InitStructure);

    GPIO_InitStructure.GPIO_Pin =GPIO_Pin_15;
    GPIO_InitStructure.GPIO_Mode = GPIO_Mode_IN_FLOATING;
    GPIO_InitStructure.GPIO_Speed = GPIO_Speed_50MHz;
    GPIO_Init(GPIOB, &GPIO_InitStructure);

    GPIO_InitStructure.GPIO_Pin = GPIO_Pin_6;
    GPIO_InitStructure.GPIO_Mode = GPIO_Mode_AF_PP;
    GPIO_InitStructure.GPIO_Speed = GPIO_Speed_50MHz;
    GPIO_Init(GPIOC, &GPIO_InitStructure);

    I2S_InitStructure.I2S_Mode = I2S_Mode_MasterRx;
    I2S_InitStructure.I2S_Standard = I2S_Standard_Phillips;
    I2S_InitStructure.I2S_DataFormat = I2S_DataFormat_16b;

    I2S_InitStructure.I2S_MCLKOutput = I2S_MCLKOutput_Enable;
    I2S_InitStructure.I2S_AudioFreq = I2S_AudioFreq_8k;
    I2S_InitStructure.I2S_CPOL = I2S_CPOL_High;
    I2S_Init(SPI2, &I2S_InitStructure);

    SPI_I2S_DMACmd(SPI2,SPI_I2S_DMAReq_Rx, ENABLE);
    I2S_Cmd(SPI2,ENABLE);  //开启I2SDMA接收8388数据  ，开启I2S就开始接收数据。
}

/*******************************************************************************
* Function Name  : DMA_Rx_Init
* Description    : Initializes the I2S2 DMA Channelx configuration.
* Input          : DMA_CHx:
*                    x can be 1 to 7.
*                  ppadr; Peripheral base address.
*                  memadr: Memory base address.
*                  bufsize: DMA channel buffer size.
* Return         : None
*******************************************************************************/
void DMA_Rx_Init( DMA_Channel_TypeDef* DMA_CHx, u32 ppadr, u32 memadr, u16 bufsize )
{
    DMA_InitTypeDef DMA_InitStructure;

    RCC_AHBPeriphClockCmd( RCC_AHBPeriph_DMA1, ENABLE );

    DMA_DeInit(DMA_CHx);

    DMA_InitStructure.DMA_PeripheralBaseAddr = ppadr;
    DMA_InitStructure.DMA_MemoryBaseAddr = memadr;
    DMA_InitStructure.DMA_DIR = DMA_DIR_PeripheralSRC;
    DMA_InitStructure.DMA_BufferSize = bufsize;
    DMA_InitStructure.DMA_PeripheralInc = DMA_PeripheralInc_Disable;
    DMA_InitStructure.DMA_MemoryInc = DMA_MemoryInc_Enable;
    DMA_InitStructure.DMA_PeripheralDataSize = DMA_PeripheralDataSize_HalfWord;
    DMA_InitStructure.DMA_MemoryDataSize = DMA_MemoryDataSize_HalfWord;
    DMA_InitStructure.DMA_Mode = DMA_Mode_Normal;
    DMA_InitStructure.DMA_Priority = DMA_Priority_VeryHigh;
    DMA_InitStructure.DMA_M2M = DMA_M2M_Disable;
    DMA_Init( DMA_CHx, &DMA_InitStructure );
}

/*******************************************************************************
* Function Name  : main
* Description    : Main program.
* Input          : None
* Return         : None
*******************************************************************************/
int main(void)
{

	NVIC_PriorityGroupConfig(NVIC_PriorityGroup_4);
	Delay_Init();
	USART_Printf_Init(256000);
	printf("SystemClk:%d\r\n",SystemCoreClock);

	Delay_Ms(20);
	GPIO_WriteBit(GPIOA,GPIO_Pin_8,1);

	ES8388_Init();				//ES8388初始化
	ES8388_Set_Volume(22);		//设置耳机音量

	ES8388_I2S_Cfg(0,3);    //配置为飞利浦格式，16bit数据
	ES8388_ADDA_Cfg(1,0);	//开启AD 关闭DA
	ES8388_Input_Cfg(0);    //AD选择1通道

	I2S2_Init();  //I2S2 端口初始化，配置I2S2 通信格式飞利浦，16位，8K  初始化结束后开启I2S2

    Delay_Ms(500); //延时500ms等待8388返回数据
	DMA_INIT();   //初始化串口DMA
    DMA_Rx_Init( DMA1_Channel4, (u32)&SPI2->DATAR, (u32)RxData, Len ); //初始化I2S2 DMA，接收8388返回数据
    DMA_Cmd( DMA1_Channel4, ENABLE );   //开启I2S2 DMA
    while( (!DMA_GetFlagStatus(DMA1_FLAG_TC4))){};    //等待一次传输完成

        I2S_Cmd(SPI2,DISABLE);  //关闭I2S2 ，8388停止返回数据
        
        USART_DMACmd(USART2,USART_DMAReq_Tx,ENABLE);    //开启串口DMA，将采集的数据通过串口打印出来
        DMA_Cmd(DMA1_Channel7, ENABLE);
        while (DMA_GetFlagStatus(DMA1_FLAG_TC7) == RESET)             /* Wait until USART2 TX DMA1 Transfer Complete */
          {
          }


	while(1);
}







