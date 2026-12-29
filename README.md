# DockSearch

A web search bar in the dock, for iOS 15 and later.

<p>
  <img src="Screenshots/home.png" width="240" alt="DockSearch in the dock on the Home Screen">
  <img src="Screenshots/search.png" width="240" alt="Typing a search with the dock raised above the keyboard">
  <img src="Screenshots/below-icons.png" width="240" alt="The search bar below the dock's icons, without its background">
</p>

## Features

- **Search from the Home Screen.** Tap the bar and the dock moves up above the keyboard. Type a search, or a full web address to open it.
- **Your default browser.** The bar shows its name and icon, and tapping the icon opens it.
- **Search engines.** Google, Baidu, Bing, Yahoo, DuckDuckGo or YouTube.
- **Appearance.** Put the bar above or below the dock's icons, with or without a background.

iPads aren't supported, as their dock floats. On iPhones with a Home button, the taller dock covers part of the sixth row of icons.

## Dependencies

- [Comet](https://github.com/ginsudev/Comet) 2.0.1 or later
- GSCore 2.0.4 or later
- PreferenceLoader

## Building

You'll need [Theos](https://theos.dev), a recent Xcode, the iOS 26.5 SDK in `$THEOS/sdks`, `ldid` and [Shook](https://github.com/ginsudev/Shook), with Comet and GSCore in `$THEOS/lib`.

```bash
make package              # Rootful
make package ROOTLESS=1   # Rootless
```

`./release.sh` builds both for release.
