CFLAGS = -O2 -Wall -Wextra -std=c99 -pedantic -Wno-unused
CC = i686-w64-mingw32-gcc
CFLAGS += -static
APPNAME = unpac

.PHONY: all clean
all: $(APPNAME)

clean:
	$(RM) $(APPNAME) $(APPNAME).exe

$(APPNAME): $(APPNAME).c
	$(CC) -s $(CFLAGS) -o $@ $^ $(LIBS)
