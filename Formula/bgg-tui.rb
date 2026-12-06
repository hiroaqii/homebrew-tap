class BggTui < Formula
  desc "TUI application for BoardGameGeek"
  homepage "https://github.com/hiroaqii/bgg-tui"
  version "0.4.2"
  license "MIT"

  on_macos do
    depends_on macos: :monterey

    on_intel do
      url "https://github.com/hiroaqii/bgg-tui/releases/download/v#{version}/bgg-tui_darwin_amd64.tar.gz"
      sha256 "3f35916d0a2c1e9340a789d132509939a69caf47696e98ce1d8f830fbc39e240"
    end
    on_arm do
      url "https://github.com/hiroaqii/bgg-tui/releases/download/v#{version}/bgg-tui_darwin_arm64.tar.gz"
      sha256 "ea96bf23f64cfebeaa9b79c6a230bb7464ebd38186d306dda26bf84971dc1e17"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/hiroaqii/bgg-tui/releases/download/v#{version}/bgg-tui_linux_amd64.tar.gz"
      sha256 "0a2a459a1746f16196c6804214e13e10fb2fe11501fe6d65cd2a871683f5c304"
    end
    on_arm do
      url "https://github.com/hiroaqii/bgg-tui/releases/download/v#{version}/bgg-tui_linux_arm64.tar.gz"
      sha256 "906ea2fac1ab5e4a3d26a83f934676fb032176bfc5f2403771e81a31efd435f2"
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
