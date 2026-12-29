# Setup

How to install what's in the tap. You need [Homebrew](https://brew.sh) first.

## Install

Use the full name:

```bash
brew install kyleseneker/tap/goedit
```

This adds the tap for you. Homebrew only loads formulae from other people's taps once you
[trust them](https://docs.brew.sh/Tap-Trust). Installing by the full name trusts that one formula and leaves the rest of
the tap alone.

## Short Names

If you add the tap yourself, `brew install goedit` says `Refusing to load formula` until you trust it:

```bash
brew tap kyleseneker/tap
brew trust kyleseneker/tap
brew install goedit
```

This trusts the whole tap, including anything I add to it later.

## Brewfile

In a `Brewfile`, the trust goes on the same line:

```ruby
brew "kyleseneker/tap/goedit", trusted: true
```

## Update

```bash
brew upgrade goedit
```

A new release gets here when [its formula is updated](publishing.md#updating), which can be a little after it's out on
GitHub.

## Remove

```bash
brew uninstall goedit
brew untap kyleseneker/tap
```

If you trusted the whole tap, `brew untrust kyleseneker/tap` takes that back.
