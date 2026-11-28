class BggTui < Formula
  desc "TUI application for BoardGameGeek"
  homepage "https://github.com/hiroaqii/bgg-tui"
  version "0.4.0"
  license "MIT"

  on_macos do
    depends_on macos: :monterey

    on_intel do
      url "https://github.com/hiroaqii/bgg-tui/releases/download/v#{version}/bgg-tui_darwin_amd64.tar.gz"
      sha256 "2410e19444946886e1e39eef75ed378ea27badc8f9a8342007ac0d5502304fbc"
    end
    on_arm do
      url "https://github.com/hiroaqii/bgg-tui/releases/download/v#{version}/bgg-tui_darwin_arm64.tar.gz"
      sha256 "60397b18f11a6f995fe7bb7a8c2ec2ed921296ef33d9013ea286d3f6436d5477"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hiroaqii/bgg-tui/releases/download/v#{version}/bgg-tui_linux_amd64.tar.gz"
      sha256 "4bfee55efefd3480ea9a55a662e0f3805514681ce5491fd42248ef94e29adc37"
    end
    on_arm do
      url "https://github.com/hiroaqii/bgg-tui/releases/download/v#{version}/bgg-tui_linux_arm64.tar.gz"
      sha256 "a14ad9621925a2bc73d8124cd8870c133a7d1118f4deb15a6b21c7df59dc9af6"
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
