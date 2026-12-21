# AIKU CLI: sign in with aiku.kr and run AIKU's operations from the terminal.
# Points at the binaries attached to each aiku-cli release; bump version and
# the four sha256 values (from the release's .sha256 files) for a new release.
class Aiku < Formula
  desc "AIKU CLI: sign in with aiku.kr and run AIKU's operations"
  homepage "https://github.com/AIKU-Official/aiku-cli"
  version "0.1.3"

  base = "https://github.com/AIKU-Official/aiku-cli/releases/download/v#{version}/aiku-v#{version}"

  on_macos do
    on_arm do
      url "#{base}-aarch64-apple-darwin.tar.gz"
      sha256 "b470fbdb46503903d5e5002bbad8352347567fd4c90193a75b2c5937ae2b9034"
    end
    on_intel do
      url "#{base}-x86_64-apple-darwin.tar.gz"
      sha256 "42dad32bb6f099055af67003b3c76b5964ee969c1c859b24a1106cb69208d037"
    end
  end

  on_linux do
    on_arm do
      url "#{base}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "996caf574ae4cf0af8ce42ef0065754c365a45b7fe437d2128dbd4222867d687"
    end
    on_intel do
      url "#{base}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3d84c58e4fa7d0f66645872b6310ad0513c68480232d1abf4e9d0ac1de054746"
    end
  end

  def install
    bin.install "aiku"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aiku --version")
  end
end
