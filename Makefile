SHELL := /bin/bash
.DEFAULT_GOAL := help

HUGO_VERSION := v0.171.1
HUGO_IMAGE   := ghcr.io/gohugoio/hugo:$(HUGO_VERSION)
UID_GID      := $(shell id -u):$(shell id -g)

DOCKER_RUN := docker run --rm \
	--user $(UID_GID) \
	-v "$(CURDIR):/src" \
	-w /src

.PHONY: help pull new-site dev build clean

help:
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-12s %s\n", $$1, $$2}'

pull:
	docker pull $(HUGO_IMAGE)

new-site:
	$(DOCKER_RUN) $(HUGO_IMAGE) new site . --force

dev:
	$(DOCKER_RUN) -p 1313:1313 $(HUGO_IMAGE) server --bind 0.0.0.0 -D

build:	clean
	$(DOCKER_RUN) $(HUGO_IMAGE) --minify

clean:
	rm -rf docs/* docs/.nojekyll
