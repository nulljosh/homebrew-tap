# homebrew-tap

```
brew install nulljosh/tap/plank-lang
brew install nulljosh/tap/nimble
brew install nulljosh/tap/keyrate
brew install nulljosh/tap/pith
brew install nulljosh/tap/turing
brew install --cask nulljosh/tap/pith-app
brew install --cask nulljosh/tap/hermes
brew install --cask nulljosh/tap/cyllene
```

`plank-lang` installs `plank.py` as `plank`. It needs `uv` (installed as a dependency) and a C compiler for linking; the first run fetches llvmlite on its own.

`keyrate` is the typing test in the terminal: it shows the keys you miss. Built from source with Swift (macOS 14 or later, or Linux).

`nimble` gives you `nimble "question"` in the terminal.

`cyllene` (formerly `hermes`) is the Mac app for App Store Connect. It pulls in the `asc` CLI it runs on.

`pith` is a compressor that starts in the middle of a file and works outward. `pith-app` is the same as a Mac app.

`turing` is [Samantha](https://turing.jaybulb.com), a small AI that lives on your computer. Start her with `samantha`. Mac and Linux.
