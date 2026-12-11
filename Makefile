OS     := $(shell uname -s | tr '[:upper:]' '[:lower:]' | sed 's/darwin/macos/')
ARCH   := $(shell uname -m | sed 's/aarch64/arm64/; s/amd64/x86_64/')

TAR := yes
SRC := $(TAR)_$(OS)_$(ARCH).s
OBJ := $(TAR).o
BIN := /usr/local/bin

ifeq ($(OS),macos)
	SDK     := $(shell xcrun -sdk macosx --show-sdk-path)
	LDFLAGS := -lSystem -syslibroot $(SDK) -e _start -arch $(ARCH)
else
	LDFLAGS := -s
endif

.PHONY: all install uninstall clean

all: $(TAR)

$(TAR): $(OBJ)
	ld $(LDFLAGS) -o $@ $<

$(OBJ): $(SRC)
	as -o $@ $<

install: $(TAR)
	install -d $(BIN)
	install -m 755 $(TAR) $(BIN)/$(TAR)

uninstall:
	rm -f $(BIN)/$(TAR)

clean:
	rm -f $(OBJ) $(TAR)

