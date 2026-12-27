CC ?= cc
CPPFLAGS += -Ilibs
CFLAGS ?= -O2 -std=gnu11
SOURCES = main.c libs/graph.c libs/hash.c libs/heap.c libs/list.c

.PHONY: all smoke clean
all: biosim

biosim: $(SOURCES) $(wildcard libs/*.h)
	$(CC) $(CPPFLAGS) $(CFLAGS) -o $@ $(SOURCES) -lm

smoke: biosim
	printf '1\n\n4\n' | ./biosim

clean:
	rm -f biosim biosim.exe
