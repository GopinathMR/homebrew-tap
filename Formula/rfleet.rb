# Homebrew formula template for rfleet. The release workflow fills in 0.3.6 and
# both sha256 values from the release's .sha256 files, then pushes the result to
# GopinathMR/homebrew-tap as Formula/rfleet.rb. See docs/homebrew-tap.md.
class Rfleet < Formula
  desc "Mirror git repos once, then build lightweight multi-repo workspaces"
  homepage "https://github.com/GopinathMR/repo-fleet"
  license "Apache-2.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.3.6/rfleet-macos-aarch64.tar.gz"
    sha256 "10bf4bc8a29ade72f14be9407118c22cf0eb1777af0f3ea477b120ab2ce2cbbd"
  else
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.3.6/rfleet-macos-x86_64.tar.gz"
    sha256 "5773f3682bdd4f43bb3fd78575510dd89d2116932233a18bf182231b310d9981"
  end

  def install
    bin.install "rfleet"
    generate_completions_from_executable(bin/"rfleet", "completion", shells: [:zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rfleet --version")
  end
end
