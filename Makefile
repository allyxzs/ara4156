CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4156-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4156 demo
grafico:
	./bin/ara4156 grafico assets/grafico.svg
serve:
	./bin/ara4156 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4156 demo
	./bin/ara4156 grafico /tmp/ara4156-grafico.svg
	diff assets/grafico.svg /tmp/ara4156-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4156-bin
clean:
	rm -f bin/ara4156-bin
