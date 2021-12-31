################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../libcpu/cpu/cpuport.c 

S_UPPER_SRCS += \
../libcpu/cpu/context_gcc.S \
../libcpu/cpu/interrupt_gcc.S 

OBJS += \
./libcpu/cpu/context_gcc.o \
./libcpu/cpu/cpuport.o \
./libcpu/cpu/interrupt_gcc.o 

S_UPPER_DEPS += \
./libcpu/cpu/context_gcc.d \
./libcpu/cpu/interrupt_gcc.d 

C_DEPS += \
./libcpu/cpu/cpuport.d 


# Each subdirectory must supply rules for building sources it contributes
libcpu/cpu/%.o: ../libcpu/cpu/%.S
	@	@	riscv-none-embed-gcc -x assembler-with-cpp -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\libraries\hal_libraries\bmsis\include" -march=rv32imafc -mabi=ilp32f -msmall-data-limit=8 -mno-save-restore -Os -fno-common -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -Wunused -Wuninitialized -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -c -o "$@" "$<"
	@	@
libcpu/cpu/%.o: ../libcpu/cpu/%.c
	@	@	riscv-none-embed-gcc  -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\include\libc" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\applications" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\board" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\libcpu\cpu" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\libraries\hal_drivers\config" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\libraries\hal_drivers" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\libraries\hal_libraries\bmsis\include" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\libraries\hal_libraries\bmsis" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\libraries\hal_libraries\ch32v307_hal\include" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\libraries\hal_libraries\ch32v307_hal" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\components\drivers\audio" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\components\drivers\include" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\components\finsh" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\components\libc\compilers\common" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\components\libc\compilers\newlib" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\components\net\at\include" -I"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rt-thread\include" -isystem"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC" -include"D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\CH32V307_RTT_VC_RC_by_es8388\CH32V307_RTT_VC_RC\rtconfig_preinc.h" -std=gnu11 -march=rv32imafc -mabi=ilp32f -msmall-data-limit=8 -mno-save-restore -Os -fno-common -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -Wunused -Wuninitialized -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@)" -c -o "$@" "$<"
	@	@

