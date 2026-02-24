# Copyright 2026 dah4k
# SPDX-License-Identifier: EPL-2.0

INPUT_LY    := $(wildcard *.ly)
OUTPUT_PDF  := $(subst .ly,.pdf,$(INPUT_LY))
PREVIEW     ?= firefox

_ANSI_NORM  := \033[0m
_ANSI_CYAN  := \033[36m

.PHONY: help usage
help usage:
	@grep -hE '^[0-9a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) \
		| awk 'BEGIN {FS = ":.*?##"}; {printf "$(_ANSI_CYAN)%-20s$(_ANSI_NORM) %s\n", $$1, $$2}'

%.pdf: %.ly
	lilypond $<

.PHONY: all
all: $(OUTPUT_PDF) ## Generate all PDFs

.PHONY: test
test: $(OUTPUT_PDF) ## Preview all PDFs
	$(PREVIEW) $^

.PHONY: clean
clean: ## Delete all PDFs
	rm -f $(OUTPUT_PDF)
