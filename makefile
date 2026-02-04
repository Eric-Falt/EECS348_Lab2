CC = g++
CFLAGS = -c -Wall

all:myprogram

myprogram: main.o isEven.o isOdd.o 
	$(CC) main.o isEven.o isOdd.o -o myprogram

main.o: main.c isEven.h isOdd.h
	$(CC) $(CFLAGS) -c main.c

isEven.o: isEven.c isEven.h
	$(CC) $(CFLAGS) -c isEven.c

isOdd.c: isOdd.c isOdd.h
	$(CC) $(CFLAGS) -c isOdd.c


clean:
	rm -rf *.o myprogram