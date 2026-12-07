class Keybroker < Formula
  desc "Let AI agents use API keys without seeing them"
  homepage "https://github.com/JCYe88/keybroker"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/JCYe88/keybroker/releases/download/v#{version}/keybroker_v#{version}_darwin_arm64.tar.gz"
      sha256 "6c24c5226e1a12c7c5267eca7e8eb6cfb2b5d6fb8a901e7f73a4bb12161d1f0b"
    end
    on_intel do
      url "https://github.com/JCYe88/keybroker/releases/download/v#{version}/keybroker_v#{version}_darwin_amd64.tar.gz"
      sha256 "0218493862313f73aa7625e65f11b8940e2b46fab7b78d1da9cb742fd126dc29"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JCYe88/keybroker/releases/download/v#{version}/keybroker_v#{version}_linux_arm64.tar.gz"
      sha256 "0a8fa163ec4096ef3a4e32cac0117f9f225088bfa08612342aa13f32cc633f8b"
    end
    on_intel do
      url "https://github.com/JCYe88/keybroker/releases/download/v#{version}/keybroker_v#{version}_linux_amd64.tar.gz"
      sha256 "0eddc306afe7d76d197ac37d39c1a3fee96b5d3a860dcc18e9493c2562198d52"
    end
  end

  def install
    bin.install "keybroker"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keybroker version")
  end
end
