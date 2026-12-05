# Homebrew formula template for rfleet. The release workflow fills in 0.3.1 and
# both sha256 values from the release's .sha256 files, then pushes the result to
# GopinathMR/homebrew-tap as Formula/rfleet.rb. See docs/homebrew-tap.md.
class Rfleet < Formula
  desc "Mirror git repos once, then build lightweight multi-repo workspaces"
  homepage "https://github.com/GopinathMR/repo-fleet"
  license "Apache-2.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.3.1/rfleet-macos-aarch64.tar.gz"
    sha256 "16fbfa6cdc9c4fe0d0ad6b15ae548f9bec3ecd01d94640928d3189cd2a006edf"
  else
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.3.1/rfleet-macos-x86_64.tar.gz"
    sha256 "baa76ab628c1fffa837e037fe41683b5f64bb69a5900a8c80f4059b9f2469f62"
  end

  def install
    bin.install "rfleet"
    generate_completions_from_executable(bin/"rfleet", "completion", shells: [:zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rfleet --version")
  end
end
