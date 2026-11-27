CC = gcc
CFLAGS = -std=c99 -O2 -Wall -Icore

all: rom sokoban

rom:
	python game/build_rom.py

sokoban: core/vm.c platforms/win_console.c
	$(CC) $(CFLAGS) core/vm.c platforms/win_console.c -o sokoban.exe

test: core/vm.c tests/test_vm.c
	$(CC) $(CFLAGS) core/vm.c tests/test_vm.c -o test_vm.exe
	test_vm.exe

clean:
	del /f /q sokoban.exe test_vm.exe 2>nul
