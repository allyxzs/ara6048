CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6048-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6048 demo
grafico:
	./bin/ara6048 grafico assets/grafico.svg
serve:
	./bin/ara6048 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6048 demo
	./bin/ara6048 grafico /tmp/ara6048-grafico.svg
	diff assets/grafico.svg /tmp/ara6048-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6048-bin
clean:
	rm -f bin/ara6048-bin
