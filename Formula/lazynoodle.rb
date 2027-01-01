class Lazynoodle < Formula
  desc "Terminal dashboard for Noodle coding agents"
  homepage "https://github.com/Jet-SI/lazynoodle"
  version "1.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Jet-SI/lazynoodle/releases/download/v#{version}/lazynoodle_v#{version}_darwin_arm64.tar.gz"
      sha256 "d42554bad1d364201afe4d4b2ba8e2b755a5a3b45bbc44f2233a5c49c5754208"
    end

    on_intel do
      url "https://github.com/Jet-SI/lazynoodle/releases/download/v#{version}/lazynoodle_v#{version}_darwin_amd64.tar.gz"
      sha256 "8f6669b32906a3614a408aca844452f09117c5bd6531990c793b3762034ad2a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Jet-SI/lazynoodle/releases/download/v#{version}/lazynoodle_v#{version}_linux_arm64.tar.gz"
      sha256 "63c478307bb7d4e48a3e5752fcc74137011df7e492fd823f5f9e58c7e048b310"
    end

    on_intel do
      url "https://github.com/Jet-SI/lazynoodle/releases/download/v#{version}/lazynoodle_v#{version}_linux_amd64.tar.gz"
      sha256 "ea3287016ec25cb88f3053b7a5434de4b4a383bf9eeed6ed6e837b438b20d699"
    end
  end

  def install
    bin.install "lazynoodle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lazynoodle --version")
  end
end
