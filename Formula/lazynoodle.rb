class Lazynoodle < Formula
  desc "Terminal dashboard for Noodle coding agents"
  homepage "https://github.com/Jet-SI/lazynoodle"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Jet-SI/lazynoodle/releases/download/v#{version}/lazynoodle_v#{version}_darwin_arm64.tar.gz"
      sha256 "fd8286fb72c9b64140f9467504e7cf1efb9ded8c700ebeb233eec1dbddc14444"
    end

    on_intel do
      url "https://github.com/Jet-SI/lazynoodle/releases/download/v#{version}/lazynoodle_v#{version}_darwin_amd64.tar.gz"
      sha256 "f819b9f81ea4fd8fbcc83188ecfba6b86f0ffb2a1850b04101d465351a769c59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Jet-SI/lazynoodle/releases/download/v#{version}/lazynoodle_v#{version}_linux_arm64.tar.gz"
      sha256 "7aebcaba49d50e740b16f4720c7dba3e455e9d84dd79f43d6640d2f872937758"
    end

    on_intel do
      url "https://github.com/Jet-SI/lazynoodle/releases/download/v#{version}/lazynoodle_v#{version}_linux_amd64.tar.gz"
      sha256 "f522074a342dc9f318f816acf073ecb97f578332882c40e1ca10c1890b11b12d"
    end
  end

  def install
    bin.install "lazynoodle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lazynoodle --version")
  end
end
