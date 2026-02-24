# Makefile for Differentially Private Monitoring draft
# Produces main.pdf from main.tex + sections/*.tex
# Produces dpm_verification.pdf (standalone TODO list)

LATEXMK  := latexmk
PDFLATEX := pdflatex
MAIN     := main
VERIFY   := dpm_verification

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
	rm -f $(VERIFY).aux $(VERIFY).log $(VERIFY).out $(VERIFY).toc \
	      $(VERIFY).fls $(VERIFY).fdb_latexmk $(VERIFY).synctex.gz \
	      $(VERIFY).pdf

# ---- Verification TODO list ----
verify: $(VERIFY).pdf

$(VERIFY).pdf: $(VERIFY).tex
	$(PDFLATEX) -interaction=nonstopmode -halt-on-error $(VERIFY).tex

# ---- Watch mode (recompile on change) ----
watch:
	$(LATEXMK) -pdf -pvc -interaction=nonstopmode $(MAIN).tex

.PHONY: all pdflatex clean watch verify
