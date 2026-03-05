# Makefile for Differentially Private Monitoring draft
# Produces main.pdf from main.tex + sections/*.tex
# Produces dpm_verification.pdf (standalone TODO list)
# Produces research_note.pdf (2-page research note)

PDFLATEX := pdflatex
MAIN     := main
VERIFY   := dpm_verification
NOTE     := research_note

# Section source files
SECTIONS := $(wildcard sections/*.tex)

# Default target
all: $(MAIN).pdf

# ---- Primary build ----
$(MAIN).pdf: $(MAIN).tex preamble.tex $(SECTIONS)
	$(PDFLATEX) -interaction=nonstopmode -halt-on-error $(MAIN).tex
	$(PDFLATEX) -interaction=nonstopmode -halt-on-error $(MAIN).tex

# ---- Research note ----
note: $(NOTE).pdf

$(NOTE).pdf: $(NOTE).tex
	$(PDFLATEX) -interaction=nonstopmode -halt-on-error $(NOTE).tex
	$(PDFLATEX) -interaction=nonstopmode -halt-on-error $(NOTE).tex

# ---- Verification TODO list ----
verify: $(VERIFY).pdf

$(VERIFY).pdf: $(VERIFY).tex
	$(PDFLATEX) -interaction=nonstopmode -halt-on-error $(VERIFY).tex

# ---- Cleanup ----
clean:
	rm -f $(MAIN).aux $(MAIN).log $(MAIN).out $(MAIN).toc \
	      $(MAIN).fls $(MAIN).fdb_latexmk $(MAIN).synctex.gz \
	      $(MAIN).bbl $(MAIN).blg $(MAIN).nav $(MAIN).snm
	rm -f $(VERIFY).aux $(VERIFY).log $(VERIFY).out $(VERIFY).toc \
	      $(VERIFY).fls $(VERIFY).fdb_latexmk $(VERIFY).synctex.gz \
	      $(VERIFY).pdf
	rm -f $(NOTE).aux $(NOTE).log $(NOTE).out $(NOTE).fls \
	      $(NOTE).fdb_latexmk $(NOTE).synctex.gz

.PHONY: all note clean verify
