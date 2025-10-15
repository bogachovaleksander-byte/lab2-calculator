CC = gcc
CFLAGS = -Wall -Iinclude

all: build/bin/calculator

build/lib/libcalculator.a: src/calculator.c 
	mkdir -p build/lib 
	$(CC) $(CFLAGS) -c src/calculator.c -o build/calculator.o 
	ar rcs build/lib/libcalculator.a build/calculator.o 

build/bin/calculator: src/main.c build/lib/libcalculator.a 
	mkdir -p build/bin 
	$(CC) $(CFLAGS) src/main.c -Lbuild/lib -lcalculator -o build/bin/calculator 

clean: 
	rm -rf build 

run: all 
	./build/bin/calculator
