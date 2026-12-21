# AIKU Homebrew tap

```sh
brew tap aiku-official/aiku   # once
brew install aiku
aiku login
```

Or in one line: `brew install aiku-official/aiku/aiku`.

`aiku login` opens aiku.kr/cli, where you approve the terminal with your AIKU account. `brew upgrade aiku` picks up new releases.

The formula installs the binaries attached to each [aiku-cli release](https://github.com/AIKU-Official/aiku-cli/releases). For a new release, bump `version` and the four `sha256` values in `Formula/aiku.rb` from that release's `.sha256` files.
