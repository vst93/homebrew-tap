class V < Formula
  desc "Gadgets under the terminal"
  homepage "https://github.com/vst93/v"
  version "0.0.19"

  livecheck do
    url :stable
    regex(/v?(\d+\.\d+\.\d+)/i)
  end

  if OS.mac?
    if Hardware::CPU.arm?
      url homepage + "/releases/download/#{version}/v-darwin-arm64.zip"
      sha256 "6448245eaaf4c365ddaa0cf9bd16f68a08701fd5ede7fb66ce87610b6c0b128f"
    else
      url homepage + "/releases/download/#{version}/v-darwin-amd64.zip"
      sha256 "016b88caacbe7f34a18ce22dfa8c27736e11aaada123c60817ccdad40262d46c"
    end
  end

  if OS.linux?
    if Hardware::CPU.arm?
      url homepage + "/releases/download/#{version}/v-linux-arm64.zip"
      sha256 "cd575a006d05ad59ce9d2fdb21b6ce87b03a110c50dc1ad3c2501fe1a5124b8c"
    else
      url homepage + "/releases/download/#{version}/v-linux-amd64.zip"
      sha256 "449561868522644f00107114e86f7d9636de2e2c1b5ba4454f5495243422da76"
    end
  end

  if url == ""
    onoe "No release found for your platform"
    exit 1
  end

  def install
    bin.install "v"
  end

  test do
    system "false"
  end
end
