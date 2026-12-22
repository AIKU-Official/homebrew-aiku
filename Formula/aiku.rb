# AIKU CLI: sign in with aiku.kr and run AIKU's operations from the terminal.
# Points at the binaries attached to each aiku-cli release; bump version and
# the four sha256 values (from the release's .sha256 files) for a new release.
class Aiku < Formula
  desc "AIKU CLI: sign in with aiku.kr and run AIKU's operations"
  homepage "https://github.com/AIKU-Official/aiku-cli"
  version "0.1.5"

  base = "https://github.com/AIKU-Official/aiku-cli/releases/download/v#{version}/aiku-v#{version}"

  on_macos do
    on_arm do
      url "#{base}-aarch64-apple-darwin.tar.gz"
      sha256 "c240143b9323948b1df6e5c2ff9eb8567ecdf9c8573574fefd6307464e6d20a7"
    end
    on_intel do
      url "#{base}-x86_64-apple-darwin.tar.gz"
      sha256 "bb5c3466cb3a2e7c647aa2e175c4f166cc70cfa07df877adcd891a8081f0d351"
    end
  end

  on_linux do
    on_arm do
      url "#{base}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a9035e726119bed5f141fdb9c13140483b91119aeff3330089314fedf4ef1842"
    end
    on_intel do
      url "#{base}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3b46a463fdb51d7274a0cc7462d2d33745cab3e579d4311d13a6582b72f48a30"
    end
  end

  def install
    bin.install "aiku"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aiku --version")
  end
end
