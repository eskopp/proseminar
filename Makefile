PAPER = ausarbeitung
TEXLIVE = docker run --rm --user $(shell id -u):$(shell id -g) -e HOME=/tmp -v $(CURDIR)/paper:/work -w /work texlive/texlive:TL2024-historic

.PHONY: paper test site serve

paper:
	$(TEXLIVE) latexmk -pdf -interaction=nonstopmode -halt-on-error $(PAPER).tex

test:
	node --test praxis/test/*.test.js

site: paper test
	mkdir -p site/static/praxis
	cp praxis/src/*.js site/static/praxis/
	cp paper/$(PAPER).pdf site/static/
	cd site && hugo --gc --minify

serve: site
	cd site && hugo server
