# naughtont3.github.io

Personal homepage, built with [Hugo](https://gohugo.io) and the
[PaperMod](https://github.com/adityatelange/hugo-PaperMod) theme, served by
GitHub Pages at <https://naughtont3.github.io>.

## Local preview

    git clone --recurse-submodules git@github.com:naughtont3/naughtont3.github.io.git
    make install        # fetch theme submodule, check hugo
    make serve          # http://localhost:1313 with live reload
    make serve-drafts   # include draft pages (cv, papers, blog)
    make stop

Publishing is just commit + `git push` to `main`; the GitHub Actions workflow
in `.github/workflows/hugo.yml` builds and deploys. One-time setup:
Settings -> Pages -> Source: "GitHub Actions".

## Installing Hugo (no sudo)

Keep the version in sync with `HUGO_VERSION` in `.github/workflows/hugo.yml`.

Linux (amd64):

    mkdir -p ~/.local/bin
    gh release download v0.172.2 -R gohugoio/hugo \
        -p 'hugo_extended_0.172.2_linux-amd64.tar.gz' -O - | tar -xz -C ~/.local/bin hugo

macOS (arm64/Intel): `brew install hugo`, or unpack the universal `.pkg`:

    gh release download v0.172.2 -R gohugoio/hugo -p 'hugo_0.172.2_darwin-universal.pkg' -D /tmp
    pkgutil --expand-full /tmp/hugo_0.172.2_darwin-universal.pkg /tmp/hugo-pkg
    cp "$(find /tmp/hugo-pkg -name hugo -type f | head -1)" ~/.local/bin/

## Layout

| Path | What |
| --- | --- |
| `hugo.yaml` | site title, landing-page intro, nav menu, social icons |
| `content/projects.md` + `data/projects.yaml` | project links (edit the YAML) |
| `content/cv.md`, `content/papers.md`, `content/posts/` | stub sections, `draft: true` for now |
| `layouts/_shortcodes/projects.html` | renders the project list |
| `assets/css/extended/custom.css` | small style tweaks on top of PaperMod |
| `archetypes/default.md` | template for `make post NAME=...` |
| `themes/PaperMod/` | theme (git submodule; `make update-theme`) |

To turn on a section: set `draft: false` in its page and uncomment its entry
under `menu:` in `hugo.yaml`.
