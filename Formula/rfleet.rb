# Homebrew formula template for rfleet. The release workflow fills in 0.1.2 and
# both sha256 values from the release's .sha256 files, then pushes the result to
# GopinathMR/homebrew-tap as Formula/rfleet.rb. See docs/homebrew-tap.md.
class Rfleet < Formula
  desc "Mirror git repos once, then build lightweight multi-repo workspaces"
  homepage "https://github.com/GopinathMR/repo-fleet"
  license "Apache-2.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.1.2/rfleet-macos-aarch64.tar.gz"
    sha256 "50d7949150ee34accc7a2f732c0e6b4f06cf6d77f90120cd5b8f02c85ada0d3e"
  else
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.1.2/rfleet-macos-x86_64.tar.gz"
    sha256 "2641885cc706ba783a6763fc7b14c0d43027ef8e7babde0f1ef128889140c433"
  end

  def install
    bin.install "rfleet"
    generate_completions_from_executable(bin/"rfleet", "completion", shells: [:zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rfleet --version")
  end
end
