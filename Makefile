CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4779-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4779 demo
grafico:
	./bin/ara4779 grafico assets/grafico.svg
serve:
	./bin/ara4779 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4779 demo
	./bin/ara4779 grafico /tmp/ara4779-grafico.svg
	diff assets/grafico.svg /tmp/ara4779-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4779-bin
clean:
	rm -f bin/ara4779-bin
