WITH_LZMADEC = 1
CFLAGS = -O2 -Wall -Wextra -std=c99 -pedantic -Wno-unused
CC = i686-w64-mingw32-gcc
CFLAGS += -static
APPNAME = fphelper

.PHONY: all clean
all: $(APPNAME)

ifeq ($(WITH_LZMADEC), 1)
CFLAGS += -DWITH_LZMADEC=1
$(APPNAME): lzma/LzmaTypes.h lzma/LzmaDecode.h lzma/LzmaDecode.c
endif

clean:
	$(RM) $(APPNAME) $(APPNAME).exe

$(APPNAME): main.c
	$(CC) -s $(CFLAGS) -o $@ $< $(LIBS)
