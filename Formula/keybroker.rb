class Keybroker < Formula
  desc "Let AI agents use API keys without seeing them"
  homepage "https://github.com/JCYe88/keybroker"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/JCYe88/keybroker/releases/download/v#{version}/keybroker_v#{version}_darwin_arm64.tar.gz"
      sha256 "9287f0af1f22d56d28430b11cb300adb63a78d0fec8a4b4b056abe8f8539aca7"
    end
    on_intel do
      url "https://github.com/JCYe88/keybroker/releases/download/v#{version}/keybroker_v#{version}_darwin_amd64.tar.gz"
      sha256 "1b5c9c0cd714f4e3727d0da484b56e191ab1e65d44849b083daedc73c493f404"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JCYe88/keybroker/releases/download/v#{version}/keybroker_v#{version}_linux_arm64.tar.gz"
      sha256 "3a2ea046f143fde1d8dfe950f575f01b1d8f7641e356cc123ac6058d6c211af9"
    end
    on_intel do
      url "https://github.com/JCYe88/keybroker/releases/download/v#{version}/keybroker_v#{version}_linux_amd64.tar.gz"
      sha256 "83ef76066ef176d27dd908fed842dbf628e7f623092d1084978f894ed36c0461"
    end
  end

  def install
    bin.install "keybroker"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keybroker version")
  end
end
