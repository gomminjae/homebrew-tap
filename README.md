# Inlay Homebrew tap

Install [Inlay](https://github.com/gomminjae/inlay) on an Apple silicon Mac with macOS 14 or later.

```sh
brew install gomminjae/tap/inlay
```

If Homebrew asks for explicit trust, run `brew trust --formula gomminjae/tap/inlay` and retry.

Install [Swift.org 6.4.3](https://www.swift.org/install/macos/), then prepare the WebAssembly SDK and open the studio.

```sh
inlay setup
inlay studio
```
