# Homebrew formula template for rfleet. The release workflow fills in 0.3.3 and
# both sha256 values from the release's .sha256 files, then pushes the result to
# GopinathMR/homebrew-tap as Formula/rfleet.rb. See docs/homebrew-tap.md.
class Rfleet < Formula
  desc "Mirror git repos once, then build lightweight multi-repo workspaces"
  homepage "https://github.com/GopinathMR/repo-fleet"
  license "Apache-2.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.3.3/rfleet-macos-aarch64.tar.gz"
    sha256 "91f646b6d2df740cce17990382dd768619db435ea12b92d05d0a02ca9b432460"
  else
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.3.3/rfleet-macos-x86_64.tar.gz"
    sha256 "3e16636554ba3bbc9c6f540b1ffeedb244b17f3fdc85fa665a9006db4a48a1c6"
  end

  def install
    bin.install "rfleet"
    generate_completions_from_executable(bin/"rfleet", "completion", shells: [:zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rfleet --version")
  end
end
