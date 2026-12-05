# Homebrew formula template for rfleet. The release workflow fills in 0.3.0 and
# both sha256 values from the release's .sha256 files, then pushes the result to
# GopinathMR/homebrew-tap as Formula/rfleet.rb. See docs/homebrew-tap.md.
class Rfleet < Formula
  desc "Mirror git repos once, then build lightweight multi-repo workspaces"
  homepage "https://github.com/GopinathMR/repo-fleet"
  license "Apache-2.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.3.0/rfleet-macos-aarch64.tar.gz"
    sha256 "9f0ae30b90017454c5db01b9ca10849d42edb586955c80f94a8b60be7c82c288"
  else
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.3.0/rfleet-macos-x86_64.tar.gz"
    sha256 "cb52165793cf85808e1eddb2dab4a19269aa86d813566d39cc95b3a7a20dea1e"
  end

  def install
    bin.install "rfleet"
    generate_completions_from_executable(bin/"rfleet", "completion", shells: [:zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rfleet --version")
  end
end
