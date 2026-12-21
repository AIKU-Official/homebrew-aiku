# AIKU CLI: sign in with aiku.kr and run AIKU's operations from the terminal.
# Points at the binaries attached to each aiku-cli release; bump version and
# the four sha256 values (from the release's .sha256 files) for a new release.
class Aiku < Formula
  desc "AIKU CLI: sign in with aiku.kr and run AIKU's operations"
  homepage "https://github.com/AIKU-Official/aiku-cli"
  version "0.1.0"

  base = "https://github.com/AIKU-Official/aiku-cli/releases/download/v#{version}/aiku-v#{version}"

  on_macos do
    on_arm do
      url "#{base}-aarch64-apple-darwin.tar.gz"
      sha256 "566e4b66bcd57adc5b956e80717a032bd2419e70ff845bbcbb2eeb75d7217312"
    end
    on_intel do
      url "#{base}-x86_64-apple-darwin.tar.gz"
      sha256 "e12c836005300578e4cb07b77e6af8a65bf842225f8c710e36d2644a67321451"
    end
  end

  on_linux do
    on_arm do
      url "#{base}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d8297545b815f2976429ce8e5898049ee1f37879e949fd29cf3f9abeb6fedf90"
    end
    on_intel do
      url "#{base}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c64f86281261b60f6451ec0da5c4f30e58dffe01d16ebc576fd701d4645a35bf"
    end
  end

  def install
    bin.install "aiku"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aiku --version")
  end
end
