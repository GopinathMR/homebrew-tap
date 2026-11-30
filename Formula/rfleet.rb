# Homebrew formula for rfleet. Copy into the tap repo as Formula/rfleet.rb.
# See docs/homebrew-tap.md. Update version and both sha256 values on every release
# (each release ships a .sha256 file next to each tarball).
class Rfleet < Formula
  desc "Mirror git repos once, then build lightweight multi-repo workspaces"
  homepage "https://github.com/GopinathMR/repo-fleet"
  version "0.1.1"
  license "Apache-2.0"

  on_arm do
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v#{version}/rfleet-macos-aarch64.tar.gz"
    sha256 "e832eadb31d07ab7dd14675a33a353d88aecf3f3f1093318a5a0aa8725412daf"
  end

  on_intel do
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v#{version}/rfleet-macos-x86_64.tar.gz"
    sha256 "8dd28dcaea20d1af21d33351b9abdb88a19d83f16f856d6237373369328b35d0"
  end

  depends_on :macos

  def install
    bin.install "rfleet"
    generate_completions_from_executable(bin/"rfleet", "completion", shells: [:zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rfleet --version")
  end
end
