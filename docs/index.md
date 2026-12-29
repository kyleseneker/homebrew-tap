# Homebrew Tap

What I publish, for [Homebrew](https://brew.sh) on macOS and Linux.

```bash
brew install kyleseneker/tap/goedit
```

## At a Glance

| Name | What It Is |
|------|------------|
| [`goedit`](https://kyle.seneker.io/goedit/) | A text editor for the terminal, with Vim's keys and nothing to set up |

Homebrew downloads the files from goedit's own [releases](https://github.com/kyleseneker/goedit/releases) and checks
them against the SHA-256 in [the formula](https://github.com/kyleseneker/homebrew-tap/blob/main/Formula/goedit.rb).
Nothing gets compiled on your machine.

## Documentation

| Topic | What You'll Find |
|-------|------------------|
| [Setup](setup.md) | Installing, updating, and removing what's in the tap |
| [Publishing](publishing.md) | How a formula is added, updated, and tested, and how these docs get published |
