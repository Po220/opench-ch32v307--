################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../libraries/hal_drivers/drv_es8388.c \
../libraries/hal_drivers/drv_gpio.c \
../libraries/hal_drivers/drv_lcd.c \
../libraries/hal_drivers/drv_soft_i2c.c \
../libraries/hal_drivers/drv_usart.c 

OBJS += \
./libraries/hal_drivers/drv_es8388.o \
./libraries/hal_drivers/drv_gpio.o \
./libraries/hal_drivers/drv_lcd.o \
./libraries/hal_drivers/drv_soft_i2c.o \
./libraries/hal_drivers/drv_usart.o 

C_DEPS += \
./libraries/hal_drivers/drv_es8388.d \
./libraries/hal_drivers/drv_gpio.d \
./libraries/hal_drivers/drv_lcd.d \
./libraries/hal_drivers/drv_soft_i2c.d \
./libraries/hal_drivers/drv_usart.d 


# Each subdirectory must supply rules for building sources it contributes
libraries/hal_drivers/%.o: ../libraries/hal_drivers/%.c
	@	@	riscv-none-embed-gcc  -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\include\libc" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\applications" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\board" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\libcpu\cpu" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\libraries\hal_drivers\config" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\libraries\hal_drivers" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\libraries\hal_libraries\bmsis\include" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\libraries\hal_libraries\bmsis" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\libraries\hal_libraries\ch32v307_hal\include" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\libraries\hal_libraries\ch32v307_hal" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\components\drivers\audio" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\components\drivers\include" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\components\finsh" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\components\libc\compilers\common" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\components\libc\compilers\newlib" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\components\net\at\include" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\include" -isystem"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC" -include"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rtconfig_preinc.h" -std=gnu11 -march=rv32imafc -mabi=ilp32f -msmall-data-limit=8 -mno-save-restore -Os -fno-common -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -Wunused -Wuninitialized -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -c -o "$@" "$<"
	@	@

