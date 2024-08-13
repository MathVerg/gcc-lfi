.PHONY: all clean setflag test.%
.SUFFIXES:

CC := gcc
LD := bfd
CFLAGS := -Wall -Wextra -Werror
LDFLAGS := -fuse-ld=$(LD) -Wl,--fatal-warnings

all: clean setflag test.i test.o test.exe

setflag:
	printf "FLAG{%s}" `hexdump -vn16 -e'4/4 "%08X" 1 "\n"' /dev/urandom` > /tmp/flag

test.%: out.%
	grep `cat /tmp/flag` $<

out.i: in.c
	$(CC) -E $< -o $@

out.o: in.i
	$(CC) $(CFLAGS) -c $< -o $@

out.exe: in.o
	$(CC) $(LDFLAGS) $< -o $@

clean:
	rm -f out.*