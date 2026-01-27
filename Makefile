
LIBUSB = 1
CFLAGS = -O2 -Wall -Wextra -std=c99 -pedantic
CFLAGS += -DUSE_LIBUSB=$(LIBUSB)
CC = i686-w64-mingw32-gcc
CFLAGS += -static
APPNAME = spd_dump

ifeq ($(LIBUSB), 1)
LIBS = -lusb-1.0
endif

.PHONY: all clean
all: $(APPNAME)

clean:
	$(RM) $(APPNAME) $(APPNAME).exe

$(APPNAME): $(APPNAME).c spd_cmd.h
	$(CC) -s $(CFLAGS) -o $@ $< $(LIBS)
