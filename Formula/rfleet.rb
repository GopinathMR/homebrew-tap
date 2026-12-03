# Homebrew formula template for rfleet. The release workflow fills in 0.2.2 and
# both sha256 values from the release's .sha256 files, then pushes the result to
# GopinathMR/homebrew-tap as Formula/rfleet.rb. See docs/homebrew-tap.md.
class Rfleet < Formula
  desc "Mirror git repos once, then build lightweight multi-repo workspaces"
  homepage "https://github.com/GopinathMR/repo-fleet"
  license "Apache-2.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.2.2/rfleet-macos-aarch64.tar.gz"
    sha256 "dd4167c71eb54407cab8bc26da3ca332c8e265f3c30923d04819bbeb44c42497"
  else
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.2.2/rfleet-macos-x86_64.tar.gz"
    sha256 "0f779b4f211454acf7f800166e6b7e6e11bba99d38db54a9003c08dbe7b36f39"
  end

  def install
    bin.install "rfleet"
    generate_completions_from_executable(bin/"rfleet", "completion", shells: [:zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rfleet --version")
  end
end
