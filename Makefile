SOURCES=$(shell find sources -name '*.ufo')
FAMILY=PeacockScratch

build: build.stamp

build.stamp: sources/config.yaml $(SOURCES)
	gftools builder sources/config.yaml && touch build.stamp

test: build
	fontbakery check-googlefonts -l FAIL --succinct fonts/ttf/$(FAMILY)-Regular.ttf

clean:
	rm -f build.stamp
