PACMAN ?= sudo pacman
ARCH_PACKAGES := texlive-basic texlive-latex texlive-latexrecommended \
	texlive-fontsrecommended texlive-xetex texlive-binextra \
	texlive-latexextra texlive-fontsextra

BUILD_SCRIPT := ./scripts/build-all.sh
FORMATS_DIR := formats
RESUME_FILE := resume.tex
OUTPUT_DIR := output
FORMAT_DIRS := $(patsubst %/$(RESUME_FILE),%,$(wildcard $(FORMATS_DIR)/*/$(RESUME_FILE)))

DOCKER ?= docker
COMPILER_IMAGE ?= latex-compiler
DOCKERFILE ?= Dockerfile
DOCKER_WORKDIR := /work
DOCKER_USER ?= $(shell id -u):$(shell id -g)
LATEXMK_FLAGS := -xelatex -interaction=nonstopmode -file-line-error -outdir=$(OUTPUT_DIR)

.DEFAULT_GOAL := build-formats
.PHONY: setup-arch build-formats get-primar build-latex-compiler-image compile-docker

setup-arch:
	$(PACMAN) -S --needed $(ARCH_PACKAGES)

build-formats:
	$(BUILD_SCRIPT)

get-primar:
	@$(BUILD_SCRIPT) --print-primary

build-latex-compiler-image:
	$(DOCKER) buildx build -t $(COMPILER_IMAGE) -f $(DOCKERFILE) .

compile-docker:
	@set -e; \
	for format in $(FORMAT_DIRS); do \
		echo "Building $$format using Docker"; \
		$(DOCKER) run --rm \
			--user "$(DOCKER_USER)" \
			-v "$(CURDIR)/$$format:$(DOCKER_WORKDIR)" \
			-w "$(DOCKER_WORKDIR)" \
			$(COMPILER_IMAGE) \
			latexmk $(LATEXMK_FLAGS) $(RESUME_FILE); \
	done
