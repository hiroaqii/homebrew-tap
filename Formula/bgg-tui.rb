class BggTui < Formula
  desc "TUI application for BoardGameGeek"
  homepage "https://github.com/hiroaqii/bgg-tui"
  version "0.4.1"
  license "MIT"

  on_macos do
    depends_on macos: :monterey

    on_intel do
      url "https://github.com/hiroaqii/bgg-tui/releases/download/v#{version}/bgg-tui_darwin_amd64.tar.gz"
      sha256 "ebfb4bf13a65c6360a4cd3cfa120998ac0783588baaf03bd8487063a0505bb05"
    end
    on_arm do
      url "https://github.com/hiroaqii/bgg-tui/releases/download/v#{version}/bgg-tui_darwin_arm64.tar.gz"
      sha256 "ff5451427de9244f01ff2338934b6355fd5702752a0a9e7b512c8464f6a0eb58"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hiroaqii/bgg-tui/releases/download/v#{version}/bgg-tui_linux_amd64.tar.gz"
      sha256 "a16c06d70e2b96726993e81f82b51a36bab893b942df6cfd78c7a506f2244782"
    end
    on_arm do
      url "https://github.com/hiroaqii/bgg-tui/releases/download/v#{version}/bgg-tui_linux_arm64.tar.gz"
      sha256 "844ddadc3c1428d922122d7924df6149e3cb8da10936865a129836e1283eda4c"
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
