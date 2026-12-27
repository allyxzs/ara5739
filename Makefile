CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5739-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5739 demo
grafico:
	./bin/ara5739 grafico assets/grafico.svg
serve:
	./bin/ara5739 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5739 demo
	./bin/ara5739 grafico /tmp/ara5739-grafico.svg
	diff assets/grafico.svg /tmp/ara5739-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5739-bin
clean:
	rm -f bin/ara5739-bin
