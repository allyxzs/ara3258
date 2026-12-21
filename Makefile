CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3258-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3258 demo
grafico:
	./bin/ara3258 grafico assets/grafico.svg
serve:
	./bin/ara3258 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3258 demo
	./bin/ara3258 grafico /tmp/ara3258-grafico.svg
	diff assets/grafico.svg /tmp/ara3258-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3258-bin
clean:
	rm -f bin/ara3258-bin
