################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
D:/data/ProductLine/RTT-ch32v307/OSDoc/opench-ch32v307/firmware/SRC/Core/core_riscv.c 

OBJS += \
./Core/core_riscv.o 

C_DEPS += \
./Core/core_riscv.d 


# Each subdirectory must supply rules for building sources it contributes
Core/core_riscv.o: D:/data/ProductLine/RTT-ch32v307/OSDoc/opench-ch32v307/firmware/SRC/Core/core_riscv.c
	@	@	riscv-none-embed-gcc -march=rv32imac -mabi=ilp32 -msmall-data-limit=8 -mno-save-restore -Os -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -Wunused -Wuninitialized  -g -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Debug" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Core" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\USART\Wifi_ESP8266\User" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Peripheral\inc" -std=gnu99 -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -c -o "$@" "$<"
	@	@

