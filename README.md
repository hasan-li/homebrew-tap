# hasan-li/tap

Homebrew tap for [Metn](https://metn.app), a Markdown editor for macOS.

```sh
brew install hasan-li/tap/metn
```

Metn updates itself, so `brew upgrade` leaves it alone. To bump the cask after a release:

```sh
v=1.4.1; s=$(curl -sL "https://github.com/hasan-li/metn-releases/releases/download/v$v/Metn-$v.dmg" | shasum -a 256 | cut -d' ' -f1)
sed -i '' -e "s/version \".*\"/version \"$v\"/" -e "s/sha256 \".*\"/sha256 \"$s\"/" Casks/metn.rb
```
