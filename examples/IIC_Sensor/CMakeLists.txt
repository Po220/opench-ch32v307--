list(APPEND TARGET_REQUIRED_SRCS ch32v30x_it.c system_ch32v30x.c 
AHT_10.c AP3216C.c IIC.c lcd.c MPU6050.c )
set(mains main.c)
generate_bin()

   