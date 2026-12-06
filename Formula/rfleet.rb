# Homebrew formula template for rfleet. The release workflow fills in 0.3.4 and
# both sha256 values from the release's .sha256 files, then pushes the result to
# GopinathMR/homebrew-tap as Formula/rfleet.rb. See docs/homebrew-tap.md.
class Rfleet < Formula
  desc "Mirror git repos once, then build lightweight multi-repo workspaces"
  homepage "https://github.com/GopinathMR/repo-fleet"
  license "Apache-2.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.3.4/rfleet-macos-aarch64.tar.gz"
    sha256 "33736b60cdfad967c935293829cdab507495306325482700e133a9a8fdf8262d"
  else
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.3.4/rfleet-macos-x86_64.tar.gz"
    sha256 "d7a4335717ae71ab40cc7ab80023916f063156cd1cba3567371e1774fab999de"
  end

  def install
    bin.install "rfleet"
    generate_completions_from_executable(bin/"rfleet", "completion", shells: [:zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rfleet --version")
  end
end
