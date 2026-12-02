# MediaGit Homebrew formula TEMPLATE.
# The `homebrew` job in .github/workflows/release.yml fills in the @...@
# placeholders from the release's .sha256 files and pushes the result to
# https://github.com/winnyboy5/homebrew-tap (Formula/mediagit.rb).
# Do not edit version or checksums here by hand.

class Mediagit < Formula
  desc "Version control for large media files"
  homepage "https://mediagit.dev"
  version "0.8.0-rc.1"
  license "BUSL-1.1"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/winnyboy5/mediagit-core/releases/download/v#{version}/mediagit-#{version}-x86_64-macos.tar.gz"
      sha256 "68a655d32de8944e48bbe5049aeac46d3dc1e803a67392678db5dfb383aa2ed1"
    elsif Hardware::CPU.arm?
      url "https://github.com/winnyboy5/mediagit-core/releases/download/v#{version}/mediagit-#{version}-aarch64-macos.tar.gz"
      sha256 "db100c2185811d7a6dd0519c0cb0a676a5be4bc57c72a44102f204921a39eae6"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/winnyboy5/mediagit-core/releases/download/v#{version}/mediagit-#{version}-x86_64-linux.tar.gz"
      sha256 "62deadd3c1501c0161d339b7959d94be12c0714846d9cbb2adeea7d33b8eb559"
    elsif Hardware::CPU.arm?
      url "https://github.com/winnyboy5/mediagit-core/releases/download/v#{version}/mediagit-#{version}-aarch64-linux.tar.gz"
      sha256 "c296ecb9b7700638fa365244725a7735350a13c5b96659723f0d80f3acb5c0f9"
    end
  end

  def install
    bin.install "mediagit"
    bin.install "mediagit-server"
  end

  test do
    system "#{bin}/mediagit", "--version"
  end
end
