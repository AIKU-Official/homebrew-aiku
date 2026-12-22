# AIKU CLI: sign in with aiku.kr and run AIKU's operations from the terminal.
# Points at the binaries attached to each aiku-cli release; bump version and
# the four sha256 values (from the release's .sha256 files) for a new release.
class Aiku < Formula
  desc "AIKU CLI: sign in with aiku.kr and run AIKU's operations"
  homepage "https://github.com/AIKU-Official/aiku-cli"
  version "0.1.4"

  base = "https://github.com/AIKU-Official/aiku-cli/releases/download/v#{version}/aiku-v#{version}"

  on_macos do
    on_arm do
      url "#{base}-aarch64-apple-darwin.tar.gz"
      sha256 "15642ffc12ddc92b5dac10dab60df59bdfbd148976e0ba4da735c3edaee6c44b"
    end
    on_intel do
      url "#{base}-x86_64-apple-darwin.tar.gz"
      sha256 "6d9fcadedc66fe036dfc118321171b62335cfa709c8985d58a0735430751b09c"
    end
  end

  on_linux do
    on_arm do
      url "#{base}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5336a3a18b2d91aaa6301290dc5b658180c3630e100dedeacd0f4ec445a3231e"
    end
    on_intel do
      url "#{base}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "010d583d61bf54c9cdc9e7b412db16d1000b7de0f7c19dff4b8d429defc41d77"
    end
  end

  def install
    bin.install "aiku"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aiku --version")
  end
end
