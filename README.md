<p align="center">
  <img src="docs/assets/logo.svg" height="160" alt="">
</p>

<h1 align="center">Homebrew Tap</h1>

<p align="center">
  What I publish, for Homebrew on macOS and Linux.
</p>

<p align="center">
  <a href="https://github.com/kyleseneker/homebrew-tap/actions/workflows/test.yml"><img src="https://github.com/kyleseneker/homebrew-tap/actions/workflows/test.yml/badge.svg" alt="Test"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/kyleseneker/homebrew-tap" alt="License"></a>
</p>

<p align="center">
  <a href="https://kyle.seneker.io/homebrew-tap/">Documentation</a> ·
  <a href="docs/setup.md">Setup</a> ·
  <a href="docs/publishing.md">Publishing</a>
</p>

---

| Name | What It Is |
|------|------------|
| [`goedit`](https://github.com/kyleseneker/goedit) | A text editor for the terminal, with Vim's keys and nothing to set up |

## Quick Start

With [Homebrew](https://brew.sh) on macOS or Linux:

```bash
brew install kyleseneker/tap/goedit
```

`brew upgrade` updates it. [Setup](docs/setup.md) covers short names, a `Brewfile`, and removing it again.

## Documentation

| Document | Description |
|----------|-------------|
| [Setup](docs/setup.md) | Installing, updating, and removing what's in the tap |
| [Publishing](docs/publishing.md) | How a formula is added, updated, and tested, and how the docs get published |

## Contributing

Each program has a file in `Formula/`. This moves one on to a new release:

```bash
sh update.sh goedit v0.6.2
```

Each push installs and tests all of them on macOS and Linux. [Publishing](docs/publishing.md) has the rest, including
what a new formula needs.

To preview the docs, run `make docs-serve`. `make docs` builds them and fails on a broken link. Both need Python 3.11
or later. Titles and headings in `docs/` use title case.

## License

[MIT](LICENSE)
