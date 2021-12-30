################################################################################
# Automatically-generated file. Do not edit!
################################################################################

-include ../makefile.init

RM := rm -rf

# All of the sources participating in the build are defined here
-include sources.mk
-include User/subdir.mk
-include Startup/subdir.mk
-include Peripheral/src/subdir.mk
-include Debug/subdir.mk
-include Core/subdir.mk
-include subdir.mk
-include objects.mk

ifneq ($(MAKECMDGOALS),clean)
ifneq ($(strip $(ASM_UPPER_DEPS)),)
-include $(ASM_UPPER_DEPS)
endif
ifneq ($(strip $(ASM_DEPS)),)
-include $(ASM_DEPS)
endif
ifneq ($(strip $(S_DEPS)),)
-include $(S_DEPS)
endif
ifneq ($(strip $(S_UPPER_DEPS)),)
-include $(S_UPPER_DEPS)
endif
ifneq ($(strip $(C_DEPS)),)
-include $(C_DEPS)
endif
endif

-include ../makefile.defs

# Add inputs and outputs from these tool invocations to the build variables 
SECONDARY_FLASH += \
Record_Play.hex \

SECONDARY_LIST += \
Record_Play.lst \

SECONDARY_SIZE += \
Record_Play.siz \


# All Target
all: Record_Play.elf secondary-outputs

# Tool invocations
Record_Play.elf: $(OBJS) $(USER_OBJS)
	@	@	riscv-none-embed-gcc -march=rv32imac -mabi=ilp32 -msmall-data-limit=8 -mno-save-restore -Os -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -Wunused -Wuninitialized  -g -T "D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Ld\Link.ld" -nostartfiles -Xlinker --gc-sections -Wl,-Map,"Record_Play.map" --specs=nano.specs --specs=nosys.specs -o "Record_Play.elf" $(OBJS) $(USER_OBJS) $(LIBS)
	@	@
Record_Play.hex: Record_Play.elf
	@	riscv-none-embed-objcopy -O ihex "Record_Play.elf"  "Record_Play.hex"
	@	@
Record_Play.lst: Record_Play.elf
	@	riscv-none-embed-objdump --all-headers --demangle --disassemble "Record_Play.elf" > "Record_Play.lst"
	@	@
Record_Play.siz: Record_Play.elf
	@	riscv-none-embed-size --format=berkeley "Record_Play.elf"
	@	@
# Other Targets
clean:
	-$(RM) $(ASM_UPPER_DEPS)$(OBJS)$(SECONDARY_FLASH)$(SECONDARY_LIST)$(SECONDARY_SIZE)$(ASM_DEPS)$(S_DEPS)$(S_UPPER_DEPS)$(C_DEPS) Record_Play.elf
	-@
secondary-outputs: $(SECONDARY_FLASH) $(SECONDARY_LIST) $(SECONDARY_SIZE)

.PHONY: all clean dependents

-include ../makefile.targets
