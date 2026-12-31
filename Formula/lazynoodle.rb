class Lazynoodle < Formula
  desc "Terminal dashboard for Noodle coding agents"
  homepage "https://github.com/Jet-SI/lazynoodle"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Jet-SI/lazynoodle/releases/download/v#{version}/lazynoodle_v#{version}_darwin_arm64.tar.gz"
      sha256 "1cc3fdc8a92c328e95bbd0cfc50ed214afe03e13a69764ab8758ac7ad0022a70"
    end

    on_intel do
      url "https://github.com/Jet-SI/lazynoodle/releases/download/v#{version}/lazynoodle_v#{version}_darwin_amd64.tar.gz"
      sha256 "9e28393b316251da6e4031f7b428126a347be228771eff16970094390d29bb39"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Jet-SI/lazynoodle/releases/download/v#{version}/lazynoodle_v#{version}_linux_arm64.tar.gz"
      sha256 "80da8bc075957e51d9b6da6f1328a6850fb6a93df6eff74ed85308f39e9c2c3f"
    end

    on_intel do
      url "https://github.com/Jet-SI/lazynoodle/releases/download/v#{version}/lazynoodle_v#{version}_linux_amd64.tar.gz"
      sha256 "ae69ea9adaf3cce06f72ec2134fbd0c39b8cd110d57eabd759b0bb9fde68abe3"
    end
  end

  def install
    bin.install "lazynoodle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lazynoodle --version")
  end
end
