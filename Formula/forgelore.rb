class Forgelore < Formula
  desc "Local-first, team-shared memory for coding agents"
  homepage "https://github.com/forgeprint/forgelore"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/forgeprint/forgelore/releases/download/v0.3.1/forgelore_darwin_arm64"
      sha256 "d82343dcae366372426a73a6c87d95edd22ae00ddc8d782c40c3ece4369eaa00"
    end
    on_intel do
      url "https://github.com/forgeprint/forgelore/releases/download/v0.3.1/forgelore_darwin_amd64"
      sha256 "ed3eedf69eac6546976779828ba94de43f1f0fcdebc533c486d84e9362632832"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/forgeprint/forgelore/releases/download/v0.3.1/forgelore_linux_arm64"
      sha256 "fb5b1cbfca2a582196ad6730e61d4aabe6c86d57873e5564cfdb8d8abb75e2a6"
    end
    on_intel do
      url "https://github.com/forgeprint/forgelore/releases/download/v0.3.1/forgelore_linux_amd64"
      sha256 "0ee6ef46211b44e2795113ca76c17f3d1313f50d10d13a3245475d2172baa6e0"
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
