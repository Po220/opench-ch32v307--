file(GLOB_RECURSE target_sources
"${CMAKE_CURRENT_SOURCE_DIR}/User/*.c"
)
list(APPEND TARGET_REQUIRED_SRCS ${target_sources})
set(mains ${CMAKE_CURRENT_SOURCE_DIR}/User/main.c)
generate_bin()


#asm
-x assembler-with-cpp -I"C:\MRS_DATA\workspace\CH32V307_RTT_VC_RC\libraries\hal_libraries\bmsis\include" 
-march=rv32imafc -mabi=ilp32f -msmall-data-limit=8 -mno-save-restore -Os -fno-common -fmessage-length=0 
-fsigned-char -ffunction-sections -fdata-sections -Wunused -Wuninitialized

#gcc
-I"C:\MRS_DATA\workspace\CH32V307_RTT_VC_RC\rt-thread\include\libc" -I"C:\MRS_DATA\workspace\CH32V307_RTT_VC_RC" 
-I"C:\MRS_DATA\workspace\CH32V307_RTT_VC_RC\applications" -I"C:\MRS_DATA\workspace\CH32V307_RTT_VC_RC\board" 
-I"C:\MRS_DATA\workspace\CH32V307_RTT_VC_RC\libcpu\cpu" -I"C:\MRS_DATA\workspace\CH32V307_RTT_VC_RC\libraries\hal_drivers" 
-I"C:\MRS_DATA\workspace\CH32V307_RTT_VC_RC\libraries\hal_libraries\bmsis\include" 
-I"C:\MRS_DATA\workspace\CH32V307_RTT_VC_RC\libraries\hal_libraries\bmsis" 
-I"C:\MRS_DATA\workspace\CH32V307_RTT_VC_RC\libraries\hal_libraries\ch32v307_hal\include" 
-I"C:\MRS_DATA\workspace\CH32V307_RTT_VC_RC\libraries\hal_libraries\ch32v307_hal" 
-I"C:\MRS_DATA\workspace\CH32V307_RTT_VC_RC\rt-thread\components\drivers\audio" 
-I"C:\MRS_DATA\workspace\CH32V307_RTT_VC_RC\rt-thread\components\drivers\include" 
-I"C:\MRS_DATA\workspace\CH32V307_RTT_VC_RC\rt-thread\components\finsh" 
-I"C:\MRS_DATA\workspace\CH32V307_RTT_VC_RC\rt-thread\components\libc\compilers\common" 
-I"C:\MRS_DATA\workspace\CH32V307_RTT_VC_RC\rt-thread\components\libc\compilers\newlib" 
-I"C:\MRS_DATA\workspace\CH32V307_RTT_VC_RC\rt-thread\components\net\at\include" 
-I"C:\MRS_DATA\workspace\CH32V307_RTT_VC_RC\rt-thread\include" -isystem"C:\MRS_DATA\workspace\CH32V307_RTT_VC_RC" 
-include"C:\MRS_DATA\workspace\CH32V307_RTT_VC_RC\rtconfig_preinc.h" -std=gnu11 -march=rv32imafc -mabi=ilp32f 
-msmall-data-limit=8 -mno-save-restore -Os -fno-common -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -Wunused -Wuninitialized

#ld
-T "C:\MRS_DATA\workspace\CH32V307_RTT_VC_RC\link.lds" -nostartfiles -Xlinker --gc-sections 
-L"C:\MRS_DATA\workspace\CH32V307_RTT_VC_RC\applications" -Wl,-Map,"rtthread.map" -Xlinker --cref 
--specs=nano.specs --specs=nosys.specs -march=rv32imafc -mabi=ilp32f -msmall-data-limit=8 -mno-save-restore -Os 
-fno-common -fmessage-length=0 -fsigned-char -ffunction-sections -fdata-sections -Wunused -Wuninitialized -nostartfiles


-O binary "rtthread.elf"