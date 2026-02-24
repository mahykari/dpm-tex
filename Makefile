# Makefile for Privacy-Preserving Runtime Verification draft
# Produces main.pdf from main.tex + sections/*.tex

LATEXMK  := latexmk
PDFLATEX := pdflatex
MAIN     := main

# Section source files
SECTIONS := $(wildcard sections/*.tex)

# Default target
all: $(MAIN).pdf

# ---- Primary build (latexmk, preferred) ----
$(MAIN).pdf: $(MAIN).tex preamble.tex $(SECTIONS)
	$(LATEXMK) -pdf -interaction=nonstopmode -halt-on-error $(MAIN).tex

# ---- Fallback: plain pdflatex (run twice for references) ----
pdflatex: $(MAIN).tex preamble.tex $(SECTIONS)
	$(PDFLATEX) -interaction=nonstopmode -halt-on-error $(MAIN).tex
	$(PDFLATEX) -interaction=nonstopmode -halt-on-error $(MAIN).tex

# ---- Cleanup ----
clean:
	$(LATEXMK) -C $(MAIN).tex 2>/dev/null || true
	rm -f $(MAIN).aux $(MAIN).log $(MAIN).out $(MAIN).toc \
	      $(MAIN).fls $(MAIN).fdb_latexmk $(MAIN).synctex.gz \
	      $(MAIN).bbl $(MAIN).blg $(MAIN).nav $(MAIN).snm

# ---- Watch mode (recompile on change) ----
watch:
	$(LATEXMK) -pdf -pvc -interaction=nonstopmode $(MAIN).tex

.PHONY: all pdflatex clean watch
