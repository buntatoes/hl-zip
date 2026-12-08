.PHONY: all build test install bench clean

PREFIX ?= $(HOME)/.local
HLC ?= hlc

all: build

build:
	mkdir -p build
	$(HLC) -O3 src/main.hln -o build/hlz

test:
	$(HLC) test tests/

install: build
	mkdir -p $(PREFIX)/bin
	cp build/hlz $(PREFIX)/bin/hlz
	chmod +x $(PREFIX)/bin/hlz

bench: build
	./bench/compare.sh

clean:
	rm -rf build
