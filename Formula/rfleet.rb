# Homebrew formula template for rfleet. The release workflow fills in 0.3.5 and
# both sha256 values from the release's .sha256 files, then pushes the result to
# GopinathMR/homebrew-tap as Formula/rfleet.rb. See docs/homebrew-tap.md.
class Rfleet < Formula
  desc "Mirror git repos once, then build lightweight multi-repo workspaces"
  homepage "https://github.com/GopinathMR/repo-fleet"
  license "Apache-2.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.3.5/rfleet-macos-aarch64.tar.gz"
    sha256 "9caa3c67ea856ab7565210cfd1c57e389394c04ee1d812cc6239aee1c9688edc"
  else
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.3.5/rfleet-macos-x86_64.tar.gz"
    sha256 "b51e7cf321a386891993d35a82620c0293f42e33cae07bd22d9a1e8bd0a15ec1"
  end

  def install
    bin.install "rfleet"
    generate_completions_from_executable(bin/"rfleet", "completion", shells: [:zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rfleet --version")
  end
end
