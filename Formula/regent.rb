# Written by regent's release workflow (.github/workflows/release.yml in frkcn/regent) from
# .github/homebrew/regent.rb there: edit that one, not the copy in the tap.
class Regent < Formula
  desc "Disposable Linux and macOS machines on your Mac, for you and your coding agents"
  homepage "https://regent.c4n.dev"
  url "https://github.com/frkcn/regent/releases/download/v0.3.0/regent-0.3.0-darwin-arm64.tar.gz"
  version "0.3.0"
  sha256 "a050c7dc6cedf80bb915cd7c8c4ec9a9f776af3f2d2ecdb566c9d4451191ada3"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "regent"
    generate_completions_from_executable(bin/"regent", "completion")
  end

  def caveats
    <<~EOS
      Set up Apple container for Linux machines (asks before each step):
        regent setup
      Teach your coding agents to use regent:
        regent skill setup
    EOS
  end

  test do
    assert_match "regent #{version}", shell_output("#{bin}/regent version")
  end
end
