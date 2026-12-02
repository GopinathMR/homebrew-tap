# Homebrew formula template for rfleet. The release workflow fills in 0.1.4 and
# both sha256 values from the release's .sha256 files, then pushes the result to
# GopinathMR/homebrew-tap as Formula/rfleet.rb. See docs/homebrew-tap.md.
class Rfleet < Formula
  desc "Mirror git repos once, then build lightweight multi-repo workspaces"
  homepage "https://github.com/GopinathMR/repo-fleet"
  license "Apache-2.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.1.4/rfleet-macos-aarch64.tar.gz"
    sha256 "695382801521d43e1e3afc2485876e1d05a6a53bca4d10ea4f57fce9027324e8"
  else
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.1.4/rfleet-macos-x86_64.tar.gz"
    sha256 "f2ae7549b2057f05245dea4006147e53e07dd7d7be001c648b6d227d37555c9d"
  end

  def install
    bin.install "rfleet"
    generate_completions_from_executable(bin/"rfleet", "completion", shells: [:zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rfleet --version")
  end
end
