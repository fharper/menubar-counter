# Menubar Counter

![Social card for Menubar Counter, with the text "A macOS menubar app that shows a number: click it to add one, right-click it to reset it or quit." Beside it, the app icon: a white +1 on an orange rounded square.](media/social-preview.png)

A macOS menubar app that shows a number: click it to add one, right-click it to reset it or quit.

## Heads-up

I didn't write this code, and I haven't reviewed it. It was written entirely by an AI coding agent, to solve one very specific problem in my own setup. It works for me, but that's the only guarantee I can give, so read it before you run it.

I'm sharing it because it might be useful to someone else, and putting useful things online is still something I care about.

Since it's built around my own needs, I may not merge pull requests, especially ones that take it in a different direction. Suggestions and issues are still welcome: if something is broken or there's a better way to do it, I'd like to know. And if you need it to work differently, fork it and make it yours.

## Requirements

macOS 13 or later.

## Install

```zsh
brew trust --cask fharper/tap/menubar-counter
brew install fharper/tap/menubar-counter
```

Menubar Counter isn't notarized, so macOS blocks its first launch. To allow it, open System Settings > Privacy & Security and click Open Anyway.

To build it from source instead, see [Build](#build).

## Build

Building needs the Xcode Command Line Tools (`xcode-select --install`), for `swiftc`.

```zsh
git clone https://github.com/fharper/menubar-counter.git
cd menubar-counter
./build.sh
```

The app lands in `build/Menubar Counter.app`, as a test build named Menubar Counter Dev with its own bundle ID, so it never mixes with an installed copy. To build the real app, run `./build.sh --release`. It's signed with the first code signing identity in your keychain, or ad-hoc if you have none.

## Use

- Click the number to add one.
- Right-click it for the menu:
  - Reset: back to 0
  - Quit

The count starts at 0 each time the app opens.
