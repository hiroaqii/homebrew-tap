class BggTui < Formula
  desc "TUI application for BoardGameGeek"
  homepage "https://github.com/hiroaqii/bgg-tui"
  version "0.4.4"
  license "MIT"

  on_macos do
    depends_on macos: :monterey

    on_intel do
      url "https://github.com/hiroaqii/bgg-tui/releases/download/v#{version}/bgg-tui_darwin_amd64.tar.gz"
      sha256 "4f85f6d5e84272f13b72f59c31d1334c2a0be7898380b5dacca0f2e250daf07e"
    end
    on_arm do
      url "https://github.com/hiroaqii/bgg-tui/releases/download/v#{version}/bgg-tui_darwin_arm64.tar.gz"
      sha256 "46873f15ab7ff257be9aaae011ba6ef7af5592676d964dda4f3b7985104945fb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hiroaqii/bgg-tui/releases/download/v#{version}/bgg-tui_linux_amd64.tar.gz"
      sha256 "42ca10925ef54a43ae6d5123180b8b3e21c2c0b243e5566ea17204f6ec6ca8db"
    end
    on_arm do
      url "https://github.com/hiroaqii/bgg-tui/releases/download/v#{version}/bgg-tui_linux_arm64.tar.gz"
      sha256 "06dfaeccb7ba7c2a891ea4260cc9dc971a9b5949069069f810587839911ba94a"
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
