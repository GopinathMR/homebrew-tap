# Homebrew formula template for rfleet. The release workflow fills in 0.1.3 and
# both sha256 values from the release's .sha256 files, then pushes the result to
# GopinathMR/homebrew-tap as Formula/rfleet.rb. See docs/homebrew-tap.md.
class Rfleet < Formula
  desc "Mirror git repos once, then build lightweight multi-repo workspaces"
  homepage "https://github.com/GopinathMR/repo-fleet"
  license "Apache-2.0"

  depends_on :macos

  if Hardware::CPU.arm?
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.1.3/rfleet-macos-aarch64.tar.gz"
    sha256 "b2d047bb8987267e50208382a536f16b340f0514dc1c536ce14a50dae5664372"
  else
    url "https://github.com/GopinathMR/repo-fleet/releases/download/v0.1.3/rfleet-macos-x86_64.tar.gz"
    sha256 "638b3a1b4c9ec72f93aaaad55c1a8412897022447f12de85c20d1fa0ed3a19bd"
  end

  def install
    bin.install "rfleet"
    generate_completions_from_executable(bin/"rfleet", "completion", shells: [:zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rfleet --version")
  end
end
