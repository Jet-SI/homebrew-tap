class Lazynoodle < Formula
  desc "Terminal dashboard for Noodle coding agents"
  homepage "https://github.com/Jet-SI/lazynoodle"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Jet-SI/lazynoodle/releases/download/v#{version}/lazynoodle_v#{version}_darwin_arm64.tar.gz"
      sha256 "38ba05ce9251b0e3c65017523050022ba850f32bf3da1f98135df7cc96628b1d"
    end

    on_intel do
      url "https://github.com/Jet-SI/lazynoodle/releases/download/v#{version}/lazynoodle_v#{version}_darwin_amd64.tar.gz"
      sha256 "f1221b5b9a50e000f82d7dfd7caed09091835b5cedfe6f12c30664cf77a47b01"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Jet-SI/lazynoodle/releases/download/v#{version}/lazynoodle_v#{version}_linux_arm64.tar.gz"
      sha256 "c00b0a2f62ab3471952604c88c5ede8902e7911b114725156a45435338d664a4"
    end

    on_intel do
      url "https://github.com/Jet-SI/lazynoodle/releases/download/v#{version}/lazynoodle_v#{version}_linux_amd64.tar.gz"
      sha256 "79913d2ad75aa872e5fb086d8f26549d3cdea46f425235d167cdb61e559cc774"
    end
  end

  def install
    bin.install "lazynoodle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lazynoodle --version")
  end
end
