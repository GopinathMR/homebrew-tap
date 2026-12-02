# Homebrew formula template for rfleet. The release workflow fills in 0.2.1 and
# both sha256 values from the release's .sha256 files, then pushes the result to
# GopinathMR/homebrew-tap as Formula/rfleet.rb. See docs/homebrew-tap.md.
class Rfleet < Formula
  desc "Mirror git repos once, then build lightweight multi-repo workspaces"
  homepage "https://github.com/GopinathMR/repo-fleet"
  license "Apache-2.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.2.1/rfleet-macos-aarch64.tar.gz"
    sha256 "12c71135851ad2e7ff8ec4bdbb35d8d596cadd065a41054d6b7374af6ff9f851"
  else
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.2.1/rfleet-macos-x86_64.tar.gz"
    sha256 "86164dd162158082df2da818f43df70863f81ab88e1ec17b5ce5ea14a6336032"
  end

  def install
    bin.install "rfleet"
    generate_completions_from_executable(bin/"rfleet", "completion", shells: [:zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rfleet --version")
  end
end
