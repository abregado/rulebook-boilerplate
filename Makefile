# ── Iron Compact Rulebook — Makefile ────────────────────────────────────────
# Works on macOS (MacTeX) and Linux (TeXLive) without modification.
# Targets: all  pdf  html  txt  clean

PANDOC   := pandoc
SOURCES  := $(sort $(wildcard src/*.md))
BUILD    := build
COMBINED := $(BUILD)/rulebook-combined.md
META     := metadata.yaml
LATEX_T  := templates/rulebook.latex
HTML_T   := templates/rulebook.html
CSS      := templates/rulebook.css
LUA_FILTER := filters/divs-to-latex.lua

PDF_OUT  := $(BUILD)/rulebook.pdf
HTML_OUT := $(BUILD)/rulebook.html
TXT_OUT  := $(BUILD)/rulebook.txt

# Shared Pandoc flags
PANDOC_FROM := --from markdown+fenced_divs+smart

# ── Default target ────────────────────────────────────────────────────────────
.PHONY: all pdf html txt clean

all: pdf html txt

# ── Combined source ───────────────────────────────────────────────────────────
$(COMBINED): $(SOURCES) | $(BUILD)
	cat $(SOURCES) > $@

$(BUILD):
	mkdir -p $(BUILD)

# ── PDF (XeLaTeX) ─────────────────────────────────────────────────────────────
pdf: $(PDF_OUT)

$(PDF_OUT): $(COMBINED) $(META) $(LATEX_T) $(LUA_FILTER)
	$(PANDOC) $(PANDOC_FROM) \
	  --to pdf \
	  --pdf-engine xelatex \
	  --lua-filter $(LUA_FILTER) \
	  --template $(LATEX_T) \
	  --metadata-file $(META) \
	  --toc \
	  --number-sections \
	  -o $@ \
	  $<

# ── HTML (self-contained) ─────────────────────────────────────────────────────
# Detect whether pandoc supports --embed-resources (pandoc >= 3) or falls back
# to --self-contained (pandoc 2.x).
PANDOC_VERSION := $(shell $(PANDOC) --version | head -1 | sed 's/pandoc //')
PANDOC_MAJOR   := $(shell echo "$(PANDOC_VERSION)" | cut -d. -f1)
ifeq ($(shell [ "$(PANDOC_MAJOR)" -ge 3 ] 2>/dev/null && echo yes),yes)
  SELF_CONTAINED := --embed-resources --standalone
else
  SELF_CONTAINED := --self-contained
endif

html: $(HTML_OUT)

$(HTML_OUT): $(COMBINED) $(META) $(HTML_T) $(CSS)
	$(PANDOC) $(PANDOC_FROM) \
	  --to html5 \
	  --template $(HTML_T) \
	  --metadata-file $(META) \
	  --css $(CSS) \
	  --toc \
	  --number-sections \
	  $(SELF_CONTAINED) \
	  -o $@ \
	  $<

# ── Plain text ────────────────────────────────────────────────────────────────
txt: $(TXT_OUT)

$(TXT_OUT): $(COMBINED) $(META)
	$(PANDOC) $(PANDOC_FROM) \
	  --to plain \
	  --metadata-file $(META) \
	  --toc \
	  -o $@ \
	  $<

# ── Clean ─────────────────────────────────────────────────────────────────────
clean:
	rm -rf $(BUILD)
