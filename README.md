# hasan-li/tap

Homebrew tap for [Metn](https://metn.app), a Markdown editor for macOS.

```sh
brew install hasan-li/tap/metn
```

This also links the `metn` command, so `metn note.md` and `metn .` work from Terminal.

Metn updates itself, so `brew upgrade` leaves it alone. The Metn release workflow bumps the cask after each release. To bump it by hand:

```sh
v=1.4.1; s=$(curl -sL "https://github.com/hasan-li/metn-releases/releases/download/v$v/Metn-$v.dmg" | shasum -a 256 | cut -d' ' -f1)
sed -i '' -e "s/version \".*\"/version \"$v\"/" -e "s/sha256 \".*\"/sha256 \"$s\"/" Casks/metn.rb
```
