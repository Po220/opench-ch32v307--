################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
D:/data/ProductLine/RTT-ch32v307/OSDoc/opench-ch32v307/firmware/SRC/BSP/AHT_10.c \
D:/data/ProductLine/RTT-ch32v307/OSDoc/opench-ch32v307/firmware/SRC/BSP/AP3216C.c \
D:/data/ProductLine/RTT-ch32v307/OSDoc/opench-ch32v307/firmware/SRC/BSP/IIC.c \
D:/data/ProductLine/RTT-ch32v307/OSDoc/opench-ch32v307/firmware/SRC/BSP/MPU6050.c \
D:/data/ProductLine/RTT-ch32v307/OSDoc/opench-ch32v307/firmware/SRC/BSP/es8388.c \
D:/data/ProductLine/RTT-ch32v307/OSDoc/opench-ch32v307/firmware/SRC/BSP/lcd.c \
D:/data/ProductLine/RTT-ch32v307/OSDoc/opench-ch32v307/firmware/SRC/BSP/ov.c 

OBJS += \
./BSP/AHT_10.o \
./BSP/AP3216C.o \
./BSP/IIC.o \
./BSP/MPU6050.o \
./BSP/es8388.o \
./BSP/lcd.o \
./BSP/ov.o 

C_DEPS += \
./BSP/AHT_10.d \
./BSP/AP3216C.d \
./BSP/IIC.d \
./BSP/MPU6050.d \
./BSP/es8388.d \
./BSP/lcd.d \
./BSP/ov.d 


# Each subdirectory must supply rules for building sources it contributes
BSP/AHT_10.o: D:/data/ProductLine/RTT-ch32v307/OSDoc/opench-ch32v307/firmware/SRC/BSP/AHT_10.c
	@	@	riscv-none-embed-gcc -march=rv32imac -mabi=ilp32 -msmall-data-limit=8 -mno-save-restore -Os -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -Wunused -Wuninitialized  -g -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Debug" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Core" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\Intergrated_Test\User" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Peripheral\inc" -std=gnu99 -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -c -o "$@" "$<"
	@	@
BSP/AP3216C.o: D:/data/ProductLine/RTT-ch32v307/OSDoc/opench-ch32v307/firmware/SRC/BSP/AP3216C.c
	@	@	riscv-none-embed-gcc -march=rv32imac -mabi=ilp32 -msmall-data-limit=8 -mno-save-restore -Os -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -Wunused -Wuninitialized  -g -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Debug" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Core" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\Intergrated_Test\User" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Peripheral\inc" -std=gnu99 -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -c -o "$@" "$<"
	@	@
BSP/IIC.o: D:/data/ProductLine/RTT-ch32v307/OSDoc/opench-ch32v307/firmware/SRC/BSP/IIC.c
	@	@	riscv-none-embed-gcc -march=rv32imac -mabi=ilp32 -msmall-data-limit=8 -mno-save-restore -Os -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -Wunused -Wuninitialized  -g -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Debug" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Core" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\Intergrated_Test\User" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Peripheral\inc" -std=gnu99 -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -c -o "$@" "$<"
	@	@
BSP/MPU6050.o: D:/data/ProductLine/RTT-ch32v307/OSDoc/opench-ch32v307/firmware/SRC/BSP/MPU6050.c
	@	@	riscv-none-embed-gcc -march=rv32imac -mabi=ilp32 -msmall-data-limit=8 -mno-save-restore -Os -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -Wunused -Wuninitialized  -g -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Debug" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Core" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\Intergrated_Test\User" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Peripheral\inc" -std=gnu99 -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -c -o "$@" "$<"
	@	@
BSP/es8388.o: D:/data/ProductLine/RTT-ch32v307/OSDoc/opench-ch32v307/firmware/SRC/BSP/es8388.c
	@	@	riscv-none-embed-gcc -march=rv32imac -mabi=ilp32 -msmall-data-limit=8 -mno-save-restore -Os -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -Wunused -Wuninitialized  -g -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Debug" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Core" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\Intergrated_Test\User" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Peripheral\inc" -std=gnu99 -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -c -o "$@" "$<"
	@	@
BSP/lcd.o: D:/data/ProductLine/RTT-ch32v307/OSDoc/opench-ch32v307/firmware/SRC/BSP/lcd.c
	@	@	riscv-none-embed-gcc -march=rv32imac -mabi=ilp32 -msmall-data-limit=8 -mno-save-restore -Os -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -Wunused -Wuninitialized  -g -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Debug" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Core" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\Intergrated_Test\User" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Peripheral\inc" -std=gnu99 -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -c -o "$@" "$<"
	@	@
BSP/ov.o: D:/data/ProductLine/RTT-ch32v307/OSDoc/opench-ch32v307/firmware/SRC/BSP/ov.c
	@	@	riscv-none-embed-gcc -march=rv32imac -mabi=ilp32 -msmall-data-limit=8 -mno-save-restore -Os -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -Wunused -Wuninitialized  -g -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Debug" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Core" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\Intergrated_Test\User" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Peripheral\inc" -std=gnu99 -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -c -o "$@" "$<"
	@	@

