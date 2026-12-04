DIR := ${CURDIR}

os := $(shell uname -s)
arch := $(shell uname -m)
ifeq ($(arch),arm64)
arch := aarch64
endif

rumdl_version := v0.3.10

ifeq ($(os)-$(arch),Linux-x86_64)
rumdl_target := x86_64-unknown-linux-musl
rumdl_sha256 := ecd0a42518ccf38943d5f80db6e866954b5bd64780d4651eda1a9c731ae6fdc8
else ifeq ($(os)-$(arch),Linux-aarch64)
rumdl_target := aarch64-unknown-linux-musl
rumdl_sha256 := 94c1cd32b52a44a52346a21661bb869dd2386f226b37c50c4ec7f19dfe1d182c
else ifeq ($(os)-$(arch),Darwin-x86_64)
rumdl_target := x86_64-apple-darwin
rumdl_sha256 := c454cfb398a05afd7485b6651040fbc92c1583b2a8c8f4f42b073aef7c4bc8f1
else ifeq ($(os)-$(arch),Darwin-aarch64)
rumdl_target := aarch64-apple-darwin
rumdl_sha256 := cc4980510625d9e676aa54608f0fdb3f50a157b7791cf4cef64994b11646bbe5
else
$(error unsupported OS/ARCH: $(os)/$(arch))
endif

rumdl_dir := $(DIR)/.build/$(rumdl_target)/rumdl/$(rumdl_version)
rumdl_bin := $(rumdl_dir)/rumdl
rumdl_tarball := rumdl-$(rumdl_version)-$(rumdl_target).tar.gz
rumdl_url := https://github.com/rvben/rumdl/releases/download/$(rumdl_version)/$(rumdl_tarball)

.PHONY: lint fmt

lint: $(rumdl_bin)
	@$(rumdl_bin) check .

fmt: $(rumdl_bin)
	@$(rumdl_bin) fmt .

$(rumdl_bin):
	@echo "Installing rumdl $(rumdl_version)..."
	@rm -rf $(dir $(rumdl_dir))
	@mkdir -p $(rumdl_dir)
	@curl -sSfL -o $(rumdl_dir)/$(rumdl_tarball) $(rumdl_url)
	@cd $(rumdl_dir) && echo "$(rumdl_sha256)  $(rumdl_tarball)" | shasum -a 256 -c - >/dev/null
	@tar -xzf $(rumdl_dir)/$(rumdl_tarball) -C $(rumdl_dir) rumdl
	@rm $(rumdl_dir)/$(rumdl_tarball)
