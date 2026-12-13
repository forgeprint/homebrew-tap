class Forgelore < Formula
  desc "Local-first, team-shared memory for coding agents"
  homepage "https://github.com/forgeprint/forgelore"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/forgeprint/forgelore/releases/download/v0.3.2/forgelore_darwin_arm64"
      sha256 "03d0e6cc61a72ddcfa38f86076827b443b84fedeed04154ea0f0ef069fea0115"
    end
    on_intel do
      url "https://github.com/forgeprint/forgelore/releases/download/v0.3.2/forgelore_darwin_amd64"
      sha256 "59998d23f7ee908e940d9d2c89ab5aecc84721c19b96204f76b20836b78d4f50"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/forgeprint/forgelore/releases/download/v0.3.2/forgelore_linux_arm64"
      sha256 "194154aefa66a097452cb99b2678b76eb183e33d30c5d6a313937e5f5ca4c751"
    end
    on_intel do
      url "https://github.com/forgeprint/forgelore/releases/download/v0.3.2/forgelore_linux_amd64"
      sha256 "d4661fe58da214e56868a35a54a1b53e804fb5287076b3e0b909be5ffa149261"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    chmod 0755, "forgelore_#{os}_#{arch}"
    bin.install "forgelore_#{os}_#{arch}" => "forgelore"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forgelore --version")
  end
end
