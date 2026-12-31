class Lazynoodle < Formula
  desc "Terminal dashboard for Noodle coding agents"
  homepage "https://github.com/Jet-SI/lazynoodle"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Jet-SI/lazynoodle/releases/download/v#{version}/lazynoodle_v#{version}_darwin_arm64.tar.gz"
      sha256 "c2a378b955991f6c40a5ad3e5390cf4773e34870abc03219ee6eb2fb80706876"
    end

    on_intel do
      url "https://github.com/Jet-SI/lazynoodle/releases/download/v#{version}/lazynoodle_v#{version}_darwin_amd64.tar.gz"
      sha256 "1d63d6c710fd67ce2bf81d138014d42a0529283c490c0e95c750fe72c05b8f7a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Jet-SI/lazynoodle/releases/download/v#{version}/lazynoodle_v#{version}_linux_arm64.tar.gz"
      sha256 "8bded9f31f868f2b049bcbda50a1ece8469ee971cc4174a1255a97e7b6c54a17"
    end

    on_intel do
      url "https://github.com/Jet-SI/lazynoodle/releases/download/v#{version}/lazynoodle_v#{version}_linux_amd64.tar.gz"
      sha256 "58f13b1fd32122d4206a9c7595be3fab5080e97cc4a0bf42a536aebd8611eab5"
    end
  end

  def install
    bin.install "lazynoodle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lazynoodle --version")
  end
end
