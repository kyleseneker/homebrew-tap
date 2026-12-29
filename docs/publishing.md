# Publishing

How formulae and these docs get here.

## Adding

Each program has a file in `Formula/`, such as
[`goedit.rb`](https://github.com/kyleseneker/homebrew-tap/blob/main/Formula/goedit.rb). A new one needs:

- The version in every `url`, with the file's `sha256` on the line after it. `update.sh` changes both.
- A `test` block that runs the program.
- A row in the tables in `README.md` and `docs/index.md`.

## Updating

Once a program has a new release on GitHub, this moves its formula on to it:

```bash
sh update.sh goedit v0.6.2
```

`update.sh` puts the version in each `url`, downloads the file, and writes down its SHA-256. If a download fails, it
leaves the formula as it was. Committing and pushing the change is up to you.

## Testing

A push to `main` starts the [Test workflow](https://github.com/kyleseneker/homebrew-tap/actions/workflows/test.yml). It
adds the tap the way anyone would, then installs every formula and runs `brew test` and `brew audit --strict` on it. It
does this on Linux, on Intel and ARM, and on macOS with Apple silicon. The files for Intel Macs aren't tried.

It installs what's already on `main`, so a mistake shows up after the push, not before.

## Docs

These pages are built with MkDocs from `docs/`. A push to `main` that changes them builds them again and publishes them
with GitHub Pages.
