# Inlay Homebrew tap

Install [Inlay](https://github.com/gomminjae/inlay) on an Apple silicon Mac with macOS 14 or later.

```sh
brew tap gomminjae/tap
brew trust --formula gomminjae/tap/inlay
brew install gomminjae/tap/inlay
```

Homebrew 7 requires the explicit formula trust step.

Install [Swift.org 6.4.3](https://www.swift.org/install/macos/), then prepare the WebAssembly SDK and open the studio.

```sh
inlay setup
inlay studio
```
