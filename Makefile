DIR := ${CURDIR}

os := $(shell uname -s)
arch := $(shell uname -m)
ifeq ($(arch),arm64)
arch := aarch64
endif

rumdl_version := v0.3.10
typos_version := v1.53.0

ifeq ($(os)-$(arch),Linux-x86_64)
target := x86_64-unknown-linux-musl
rumdl_sha256 := ecd0a42518ccf38943d5f80db6e866954b5bd64780d4651eda1a9c731ae6fdc8
typos_sha256 := e9f7ad767336661a22b4977e929bdb8fef3d3d1ddb630e0cace651058e762681
else ifeq ($(os)-$(arch),Linux-aarch64)
target := aarch64-unknown-linux-musl
rumdl_sha256 := 94c1cd32b52a44a52346a21661bb869dd2386f226b37c50c4ec7f19dfe1d182c
typos_sha256 := 836dc050ba38f728ec8ed35ecb6d47d2959a8a6a9f22003c2dac0e08e605f7e6
else ifeq ($(os)-$(arch),Darwin-x86_64)
target := x86_64-apple-darwin
rumdl_sha256 := c454cfb398a05afd7485b6651040fbc92c1583b2a8c8f4f42b073aef7c4bc8f1
typos_sha256 := 5324d78ad8e0ee0579e515fdfb473c5730b5c76ebbc3da99832f5c48bd08e3b2
else ifeq ($(os)-$(arch),Darwin-aarch64)
target := aarch64-apple-darwin
rumdl_sha256 := cc4980510625d9e676aa54608f0fdb3f50a157b7791cf4cef64994b11646bbe5
typos_sha256 := a4877e9ec7062dcd4115a65184c31452dbdc59f06e42c81e13a2230710d92717
else
$(error unsupported OS/ARCH: $(os)/$(arch))
endif

rumdl_dir := $(DIR)/.build/$(target)/rumdl/$(rumdl_version)
rumdl_bin := $(rumdl_dir)/rumdl
rumdl_tarball := rumdl-$(rumdl_version)-$(target).tar.gz
rumdl_url := https://github.com/rvben/rumdl/releases/download/$(rumdl_version)/$(rumdl_tarball)

typos_dir := $(DIR)/.build/$(target)/typos/$(typos_version)
typos_bin := $(typos_dir)/typos
typos_tarball := typos-$(typos_version)-$(target).tar.gz
typos_url := https://github.com/crate-ci/typos/releases/download/$(typos_version)/$(typos_tarball)

TYPOS_FORMAT ?= brief

.PHONY: lint lint-markdown lint-spelling fmt

lint: lint-markdown lint-spelling

lint-markdown: $(rumdl_bin)
	@$(rumdl_bin) check .

lint-spelling: $(typos_bin)
	@$(typos_bin) --format $(TYPOS_FORMAT)

fmt: $(rumdl_bin) $(typos_bin)
	@$(rumdl_bin) fmt .
	@$(typos_bin) --write-changes

$(rumdl_bin):
	@echo "Installing rumdl $(rumdl_version)..."
	@rm -rf $(dir $(rumdl_dir))
	@mkdir -p $(rumdl_dir)
	@curl -sSfL -o $(rumdl_dir)/$(rumdl_tarball) $(rumdl_url)
	@cd $(rumdl_dir) && echo "$(rumdl_sha256)  $(rumdl_tarball)" | shasum -a 256 -c - >/dev/null
	@tar -xzf $(rumdl_dir)/$(rumdl_tarball) -C $(rumdl_dir) rumdl
	@rm $(rumdl_dir)/$(rumdl_tarball)

$(typos_bin):
	@echo "Installing typos $(typos_version)..." >&2
	@rm -rf $(dir $(typos_dir))
	@mkdir -p $(typos_dir)
	@curl -sSfL -o $(typos_dir)/$(typos_tarball) $(typos_url)
	@cd $(typos_dir) && echo "$(typos_sha256)  $(typos_tarball)" | shasum -a 256 -c - >/dev/null
	@tar -xzf $(typos_dir)/$(typos_tarball) -C $(typos_dir) ./typos
	@rm $(typos_dir)/$(typos_tarball)
