class Hopkey < Formula
  desc "A hotkey daemon for macOS"
  homepage "https://github.com/bajankristof/hopkey"
  version "0.1.0"
  license "MIT"

  depends_on macos: :sequoia

  url "https://github.com/bajankristof/hopkey/releases/download/v#{version}/hopkey-amd64.zip"
  sha256 "ead94e7bc631563d737db6d8d163570e4936319a0dc83becd4274663f98547ca"
  on_arm do
    url "https://github.com/bajankristof/hopkey/releases/download/v#{version}/hopkey-arm64.zip"
    sha256 "4cd590e32abd28146869050e7e8b33882580bfac1a19994ab185bcc20029dccc"
  end

  def install
    bin.install "hopkey"
  end

  def post_install
    system "xattr", "-d", "com.apple.quarantine", "#{bin}/hopkey"
  end

  test do
    system "#{bin}/hopkey", "-v"
  end
end

