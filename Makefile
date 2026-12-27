CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5153-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5153 demo
grafico:
	./bin/ara5153 grafico assets/grafico.svg
serve:
	./bin/ara5153 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5153 demo
	./bin/ara5153 grafico /tmp/ara5153-grafico.svg
	diff assets/grafico.svg /tmp/ara5153-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5153-bin
clean:
	rm -f bin/ara5153-bin
