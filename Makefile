.PHONY: all clean setflag test.%

CC := gcc
LD := bfd
CFLAGS := -Wall -Wextra -Werror
LDFLAGS := -fuse-ld=$(LD) -Wl,--fatal-warnings

all: clean setflag test.c test.o test.exe

setflag:
	printf "FLAG{%s}" `hexdump -vn16 -e'4/4 "%08X" 1 "\n"' /dev/urandom` > /tmp/flag

test.%: out.%
	strings out.$* | grep `cat /tmp/flag`

out.c: in.preproc.c
	$(CC) -E $< -o $@

out.o: in.c
	$(CC) $(CFLAGS) -fpreprocessed -c $< -o $@

out.exe: in.o
	$(CC) $(LDFLAGS) $< -o $@

clean:
	rm -f out.*