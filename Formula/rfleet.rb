# Homebrew formula template for rfleet. The release workflow fills in 0.3.2 and
# both sha256 values from the release's .sha256 files, then pushes the result to
# GopinathMR/homebrew-tap as Formula/rfleet.rb. See docs/homebrew-tap.md.
class Rfleet < Formula
  desc "Mirror git repos once, then build lightweight multi-repo workspaces"
  homepage "https://github.com/GopinathMR/repo-fleet"
  license "Apache-2.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.3.2/rfleet-macos-aarch64.tar.gz"
    sha256 "492ce5d5baa5b99918298bdbf36392cb5164565dd9abf34a1d38e57ceaabae87"
  else
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.3.2/rfleet-macos-x86_64.tar.gz"
    sha256 "9e96af92cb3efb778ecaaf80542e1627304d1325833cf6df57041d02a6054d67"
  end

  def install
    bin.install "rfleet"
    generate_completions_from_executable(bin/"rfleet", "completion", shells: [:zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rfleet --version")
  end
end
