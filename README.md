# AIKU Homebrew tap

```sh
brew install aiku-official/aiku/aiku
aiku login
```

The first install uses the full name: Homebrew 7 then trusts this formula, which `brew tap` followed by `brew install aiku` does not. After that, `aiku` alone works, as in `brew upgrade aiku`.

`aiku login` opens aiku.kr/cli, where you approve the terminal with your AIKU account.

The formula installs the binaries attached to each [aiku-cli release](https://github.com/AIKU-Official/aiku-cli/releases). For a new release, bump `version` and the four `sha256` values in `Formula/aiku.rb` from that release's `.sha256` files.
