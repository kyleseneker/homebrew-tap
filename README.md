# Homebrew Tap

What I publish, for [Homebrew](https://brew.sh) on macOS and Linux:

```bash
brew install kyleseneker/tap/goedit
```

| Name | What It Is |
|------|------------|
| [`goedit`](https://github.com/kyleseneker/goedit) | A text editor for the terminal, with Vim's keys and nothing to set up |

`brew upgrade` updates them.

## Adding and Updating

Each one is a file in `Formula`. A new one needs a `test` block and a row in the table above. This moves one on to a new
release:

```bash
sh update.sh goedit v0.6.1
```

Each push installs and tests all of them on macOS and Linux.
