CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5714-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5714 demo
grafico:
	./bin/ara5714 grafico assets/grafico.svg
serve:
	./bin/ara5714 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5714 demo
	./bin/ara5714 grafico /tmp/ara5714-grafico.svg
	diff assets/grafico.svg /tmp/ara5714-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5714-bin
clean:
	rm -f bin/ara5714-bin
