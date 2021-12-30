################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../rt-thread/src/clock.c \
../rt-thread/src/components.c \
../rt-thread/src/device.c \
../rt-thread/src/idle.c \
../rt-thread/src/ipc.c \
../rt-thread/src/irq.c \
../rt-thread/src/kservice.c \
../rt-thread/src/mem.c \
../rt-thread/src/memheap.c \
../rt-thread/src/mempool.c \
../rt-thread/src/object.c \
../rt-thread/src/scheduler.c \
../rt-thread/src/thread.c \
../rt-thread/src/timer.c 

OBJS += \
./rt-thread/src/clock.o \
./rt-thread/src/components.o \
./rt-thread/src/device.o \
./rt-thread/src/idle.o \
./rt-thread/src/ipc.o \
./rt-thread/src/irq.o \
./rt-thread/src/kservice.o \
./rt-thread/src/mem.o \
./rt-thread/src/memheap.o \
./rt-thread/src/mempool.o \
./rt-thread/src/object.o \
./rt-thread/src/scheduler.o \
./rt-thread/src/thread.o \
./rt-thread/src/timer.o 

C_DEPS += \
./rt-thread/src/clock.d \
./rt-thread/src/components.d \
./rt-thread/src/device.d \
./rt-thread/src/idle.d \
./rt-thread/src/ipc.d \
./rt-thread/src/irq.d \
./rt-thread/src/kservice.d \
./rt-thread/src/mem.d \
./rt-thread/src/memheap.d \
./rt-thread/src/mempool.d \
./rt-thread/src/object.d \
./rt-thread/src/scheduler.d \
./rt-thread/src/thread.d \
./rt-thread/src/timer.d 


# Each subdirectory must supply rules for building sources it contributes
rt-thread/src/%.o: ../rt-thread/src/%.c
	@	@	riscv-none-embed-gcc  -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\include\libc" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\applications" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\board" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\libcpu\cpu" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\libraries\hal_drivers\config" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\libraries\hal_drivers" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\libraries\hal_libraries\bmsis\include" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\libraries\hal_libraries\bmsis" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\libraries\hal_libraries\ch32v307_hal\include" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\libraries\hal_libraries\ch32v307_hal" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\components\drivers\audio" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\components\drivers\include" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\components\finsh" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\components\libc\compilers\common" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\components\libc\compilers\newlib" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\components\net\at\include" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\include" -isystem"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC" -include"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rtconfig_preinc.h" -std=gnu11 -march=rv32imafc -mabi=ilp32f -msmall-data-limit=8 -mno-save-restore -Os -fno-common -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -Wunused -Wuninitialized -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -c -o "$@" "$<"
	@	@

