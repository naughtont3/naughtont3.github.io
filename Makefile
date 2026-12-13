HUGO ?= hugo

.PHONY: help install serve serve-drafts stop build clean post update-theme

help:
	@echo "Available commands:"
	@echo "  make install          - Fetch the PaperMod theme (git submodule) and check hugo"
	@echo "  make serve            - Start Hugo server at http://localhost:1313 (live reload)"
	@echo "  make serve-drafts     - Same, but also show draft pages/posts"
	@echo "  make stop             - Stop the running Hugo server"
	@echo "  make build            - Build the site into public/"
	@echo "  make clean            - Remove generated files"
	@echo "  make post NAME=title  - Create a new draft post content/posts/<title>.md"
	@echo "  make update-theme     - Update PaperMod to its latest commit"
	@echo ""
	@echo "Publishing: commit and 'git push' to main -- GitHub Actions builds and deploys."

install:
	git submodule update --init --recursive
	@command -v $(HUGO) >/dev/null 2>&1 || { \
		echo "Error: hugo not found. See README.md (install to ~/.local/bin, no sudo)."; \
		exit 1; \
	}
	@$(HUGO) version

serve:
	$(HUGO) server

serve-drafts:
	$(HUGO) server -D

stop:
	@echo "Stopping Hugo server..."
	@pkill -f "hugo server" || echo "No Hugo server found running"

build:
	$(HUGO) --gc --minify

clean:
	rm -rf public resources/_gen .hugo_build.lock

post:
	@test -n "$(NAME)" || { echo "Usage: make post NAME=my-post-title"; exit 1; }
	$(HUGO) new content posts/$(NAME).md

update-theme:
	git submodule update --remote themes/PaperMod
