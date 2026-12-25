# Jason Bates's Homebrew tap

[AeroSpace Alpha](https://github.com/JasonBates/AeroSpace-Alpha) is a tiling window manager for large and multi-monitor Macs, forked from [AeroSpace](https://github.com/nikitabobko/AeroSpace).

```sh
brew install --cask jasonbates/tap/aerospace-alpha
```

If Homebrew asks you to trust it first, trust only this app rather than the whole tap:

```sh
brew trust --cask jasonbates/tap/aerospace-alpha
```

Uninstall stock AeroSpace first (`brew uninstall --cask aerospace`), because both use the same app name and command. Your `~/.aerospace.toml` stays where it is. Open AeroSpace after installing and grant Accessibility access when macOS asks.

Update with `brew upgrade --cask aerospace-alpha`. This quits AeroSpace, so open it again afterwards.

## What protects the download

- The cask fixes the SHA-256 checksum of each release. Homebrew refuses a file that differs.
- Alpha is signed with an Apple Developer ID and notarized by Apple. The cask leaves macOS's quarantine check in place, so Gatekeeper checks the app when you first open it.
- Before the cask moves to a new release, a script downloads the published file and checks that the signature belongs to the usual developer and that Apple has notarized both the app and the command-line tool. It never moves to an older version.

To check the installed app yourself:

```sh
spctl --assess --type execute --verbose /Applications/AeroSpace.app
```

Please report a security problem [privately](https://github.com/JasonBates/homebrew-tap/security/advisories/new), and anything else in the [Alpha issues](https://github.com/JasonBates/AeroSpace-Alpha/issues).
