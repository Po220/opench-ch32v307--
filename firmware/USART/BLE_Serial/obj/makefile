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
BLE_Seial.hex \

SECONDARY_LIST += \
BLE_Seial.lst \

SECONDARY_SIZE += \
BLE_Seial.siz \


# All Target
all: BLE_Seial.elf secondary-outputs

# Tool invocations
BLE_Seial.elf: $(OBJS) $(USER_OBJS)
	@	@	riscv-none-embed-gcc -march=rv32imac -mabi=ilp32 -msmall-data-limit=8 -mno-save-restore -Os -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -Wunused -Wuninitialized  -g -T "D:\data\ProductLine\RTT-ch32v307\OSDoc\opench-ch32v307\firmware\SRC\Ld\Link.ld" -nostartfiles -Xlinker --gc-sections -Wl,-Map,"BLE_Seial.map" --specs=nano.specs --specs=nosys.specs -o "BLE_Seial.elf" $(OBJS) $(USER_OBJS) $(LIBS)
	@	@
BLE_Seial.hex: BLE_Seial.elf
	@	riscv-none-embed-objcopy -O ihex "BLE_Seial.elf"  "BLE_Seial.hex"
	@	@
BLE_Seial.lst: BLE_Seial.elf
	@	riscv-none-embed-objdump --all-headers --demangle --disassemble "BLE_Seial.elf" > "BLE_Seial.lst"
	@	@
BLE_Seial.siz: BLE_Seial.elf
	@	riscv-none-embed-size --format=berkeley "BLE_Seial.elf"
	@	@
# Other Targets
clean:
	-$(RM) $(ASM_UPPER_DEPS)$(OBJS)$(SECONDARY_FLASH)$(SECONDARY_LIST)$(SECONDARY_SIZE)$(ASM_DEPS)$(S_DEPS)$(S_UPPER_DEPS)$(C_DEPS) BLE_Seial.elf
	-@
secondary-outputs: $(SECONDARY_FLASH) $(SECONDARY_LIST) $(SECONDARY_SIZE)

.PHONY: all clean dependents

-include ../makefile.targets
