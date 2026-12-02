# Homebrew formula template for rfleet. The release workflow fills in 0.2.0 and
# both sha256 values from the release's .sha256 files, then pushes the result to
# GopinathMR/homebrew-tap as Formula/rfleet.rb. See docs/homebrew-tap.md.
class Rfleet < Formula
  desc "Mirror git repos once, then build lightweight multi-repo workspaces"
  homepage "https://github.com/GopinathMR/repo-fleet"
  license "Apache-2.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.2.0/rfleet-macos-aarch64.tar.gz"
    sha256 "1d6507062f27caec8f3b4a208ba8425543331f5bd6cf8b0c4fb2ce7eb957b80b"
  else
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.2.0/rfleet-macos-x86_64.tar.gz"
    sha256 "edcdc654e53745cf6919231d1f79f5198b750cf3ceafb694a3b69840251139e5"
  end

  def install
    bin.install "rfleet"
    generate_completions_from_executable(bin/"rfleet", "completion", shells: [:zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rfleet --version")
  end
end
