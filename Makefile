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
mk_patch:=$(abspath $(lastword $(MAKEFILE_LIST)))
#mk_patch:=$(shell pwd $(CURDIR))
APP?=Integrated_Test
export APP

.PHONY : build

download:
	cmake -E make_directory build.make
	cmake -E copy project.build build.make
	make download -C ./build.make -f ./project.build

build_eclipse:
	@rm -rf build.eclipse
	cmake -E make_directory build.eclipse
	cmake -E copy project.build build.eclipse
	make build_eclipse_ninja -C ./build.eclipse -f ./project.build

build_eclipse_make:
	@rm -rf build.eclipse
	cmake -E make_directory build.eclipse
	cmake -E copy project.build build.eclipse
	make build_eclipse_make -C ./build.eclipse -f ./project.build

build:
	cmake -E make_directory build.ninja
	cmake -E copy project.build build.ninja
	make build_ninja -C ./build.ninja -f ./project.build

build_make:	
	@rm -rf build.make
	cmake -E make_directory build.make
	cmake -E copy project.build build.make
	make build_make -C ./build.make -f ./project.build

openocd:
	openocd.exe -f firmware/SRC/tools/openocd/wch-riscv.cfg

clean:
	rm -rf output
	rm -rf build.make
	rm -rf build.eclipse
	rm -rf build.ninja
