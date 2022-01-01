############################################################################
# Copyright 2021 Salieri <f.yu@verimake.com>
# 
# Licensed to the Apache Software Foundation (ASF) under one or more
# contributor license agreements.  See the NOTICE file distributed with
# this work for additional information regarding copyright ownership.  The
# ASF licenses this file to you under the Apache License, Version 2.0 (the
# "License"); you may not use this file except in compliance with the
# License.  You may obtain a copy of the License at
# 
#   http://www.apache.org/licenses/LICENSE-2.0
# 
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS, WITHOUT
# WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.  See the
# License for the specific language governing permissions and limitations
# under the License.
###########################################################################

APP?=Integrated_Test

.PHONY : build

build:
	cmake -E make_directory build
	cd build && cmake .. -G"Ninja" -DAPP=$(APP)
	ninja -C build -j8

download:build
	ninja download -C build -j8

build_eclipse:
	@rm -rf build.eclipse
	cmake -E make_directory build.eclipse
	cd build.eclipse && cmake .. -G"Eclipse CDT4 - Ninja" -DAPP=$(APP)
	ninja -C build.eclipse -j8

earse:
	openocd.exe -f ./firmware/SRC/tools/openocd/wch-riscv.cfg -c init -c halt -c "flash erase_sector wch_riscv 0 last " -c exit

down:
#	 openocd.exe -f ./firmware/SRC/tools/openocd/wch-riscv.cfg -c init -c halt -c "program /c/Users/14542/Desktop/work/opench-ch32v307/output/Integrated_Test/Integrated_Test.hex 0x08000000" -c exit
	openocd.exe -f ./firmware/SRC/tools/openocd/wch-riscv.cfg -c init -c halt -c "program C:\Users\14542\Desktop\work\opench-ch32v307\output\Integrated_Test\Integrated_Test.hex 0x08000000 " -c exit

verify:
    openocd.exe -f ./firmware/SRC/tools/openocd/wch-riscv.cfg -c init -c halt -c "verify_image ./output/Integrated_Test/Integrated_Test.hex" -c exit

clean:
	rm -rf output
	rm -rf build.eclipse
