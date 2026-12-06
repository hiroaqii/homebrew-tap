class BggTui < Formula
  desc "TUI application for BoardGameGeek"
  homepage "https://github.com/hiroaqii/bgg-tui"
  version "0.4.3"
  license "MIT"

  on_macos do
    depends_on macos: :monterey

    on_intel do
      url "https://github.com/hiroaqii/bgg-tui/releases/download/v#{version}/bgg-tui_darwin_amd64.tar.gz"
      sha256 "5a31f82faad4558a2d718164f03126eab5714338613ac451453e2a56eb9c9a06"
    end
    on_arm do
      url "https://github.com/hiroaqii/bgg-tui/releases/download/v#{version}/bgg-tui_darwin_arm64.tar.gz"
      sha256 "e239fb7468d49ac56c07da40b8668c72c4610731d8447326051f0cac8dadfb8d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hiroaqii/bgg-tui/releases/download/v#{version}/bgg-tui_linux_amd64.tar.gz"
      sha256 "7a82d167fc2e980ca0a624cd89d454f79e7b1a8ed13b130271af4af3f56fe38a"
    end
    on_arm do
      url "https://github.com/hiroaqii/bgg-tui/releases/download/v#{version}/bgg-tui_linux_arm64.tar.gz"
      sha256 "f36e0a2620a2817ce7db63809336acfcafb0dbe18cd664b491261097e7fd2eef"
    end
  end

  def install
    bin.install "bgg-tui"
  end

  test do
    if OS.mac?
      attributes = shell_output("/usr/bin/xattr #{bin}/bgg-tui").lines.map(&:strip)
      refute_includes attributes, "com.apple.quarantine"
    end
    assert_equal version.to_s, shell_output("#{bin}/bgg-tui --version").strip
  end
end
