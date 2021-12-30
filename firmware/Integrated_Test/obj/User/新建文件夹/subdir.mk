################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../User/新建文件夹/AHT_10.c \
../User/新建文件夹/AP3216C.c \
../User/新建文件夹/IIC.c \
../User/新建文件夹/MPU6050.c \
../User/新建文件夹/es8388.c \
../User/新建文件夹/lcd.c 

OBJS += \
./User/新建文件夹/AHT_10.o \
./User/新建文件夹/AP3216C.o \
./User/新建文件夹/IIC.o \
./User/新建文件夹/MPU6050.o \
./User/新建文件夹/es8388.o \
./User/新建文件夹/lcd.o 

C_DEPS += \
./User/新建文件夹/AHT_10.d \
./User/新建文件夹/AP3216C.d \
./User/新建文件夹/IIC.d \
./User/新建文件夹/MPU6050.d \
./User/新建文件夹/es8388.d \
./User/新建文件夹/lcd.d 


# Each subdirectory must supply rules for building sources it contributes
User/新建文件夹/%.o: ../User/新建文件夹/%.c
	@	@	riscv-none-embed-gcc -march=rv32imac -mabi=ilp32 -msmall-data-limit=8 -mno-save-restore -Os -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -Wunused -Wuninitialized  -g -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Debug" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Core" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\Intergrated_Test\User" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Peripheral\inc" -std=gnu99 -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -c -o "$@" "$<"
	@	@

