# AIKU CLI: sign in with aiku.kr and run AIKU's operations from the terminal.
# Points at the binaries attached to each aiku-cli release; bump version and
# the four sha256 values (from the release's .sha256 files) for a new release.
class Aiku < Formula
  desc "AIKU CLI: sign in with aiku.kr and run AIKU's operations"
  homepage "https://github.com/AIKU-Official/aiku-cli"
  version "0.1.2"

  base = "https://github.com/AIKU-Official/aiku-cli/releases/download/v#{version}/aiku-v#{version}"

  on_macos do
    on_arm do
      url "#{base}-aarch64-apple-darwin.tar.gz"
      sha256 "25515a6deac0466361473f3a00c4006ca49d1a396ec8124311f901905ca7a6e7"
    end
    on_intel do
      url "#{base}-x86_64-apple-darwin.tar.gz"
      sha256 "a80027b19eeb3ca32bf0847507879c704d82bcb6b5987d4a75ff2924dd8804eb"
    end
  end

  on_linux do
    on_arm do
      url "#{base}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c65fbae2468c088266c5569ee2329ff05f160c4665b547eca7a2c67af030ed6d"
    end
    on_intel do
      url "#{base}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cd0dbeebea9e9f2e44ac9a7ba3477f09a0074affcb41cac78e47b46ff26c2785"
    end
  end

  def install
    bin.install "aiku"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aiku --version")
  end
end
