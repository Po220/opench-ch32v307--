list(APPEND TARGET_REQUIRED_SRCS AHT_10.c AP3216C.c ch32v30x_it.c es8388.c IIC.c lcd.c MPU6050.c system_ch32v30x.c)
set(mains main.c)
generate_bin()