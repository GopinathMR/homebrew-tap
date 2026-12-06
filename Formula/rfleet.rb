# Homebrew formula template for rfleet. The release workflow fills in 0.3.7 and
# both sha256 values from the release's .sha256 files, then pushes the result to
# GopinathMR/homebrew-tap as Formula/rfleet.rb. See docs/homebrew-tap.md.
class Rfleet < Formula
  desc "Mirror git repos once, then build lightweight multi-repo workspaces"
  homepage "https://github.com/GopinathMR/repo-fleet"
  license "Apache-2.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.3.7/rfleet-macos-aarch64.tar.gz"
    sha256 "5aa78f0d70504d33a36148f2df4c6f3e817243f6d65e19bbe9923196c5149d8a"
  else
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.3.7/rfleet-macos-x86_64.tar.gz"
    sha256 "a41ff80cc121f9e5aee68e7e270c1a7674cbc3a19bde6318b5e660731748afb2"
  end

  def install
    bin.install "rfleet"
    generate_completions_from_executable(bin/"rfleet", "completion", shells: [:zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rfleet --version")
  end
end
