class Rtw < Formula
  desc "Read the World command-line client"
  homepage "https://readtheworld.meta-mind.cn"
  version "2.0.0"

  on_macos do
    on_arm do
      url "https://readtheworld.meta-mind.cn/cli/releases/v2.0.0/rtw_v2.0.0_darwin_arm64.tar.gz"
      sha256 "2ba3912e8cf40b922f4c4ba2104f08fad3d02a70bd5863bc3a0058d5204fa4ad"
    end
    on_intel do
      url "https://readtheworld.meta-mind.cn/cli/releases/v2.0.0/rtw_v2.0.0_darwin_amd64.tar.gz"
      sha256 "a25b2c15b546059809bd89f98dc49e789792c1e30944ed10faf9d9ee6bba2136"
    end
  end

  on_linux do
    on_arm do
      url "https://readtheworld.meta-mind.cn/cli/releases/v2.0.0/rtw_v2.0.0_linux_arm64.tar.gz"
      sha256 "df4ae58c66ae62ae4b4b47178e6903f526964f001aa7f9d6eaf6e88f61dd20f4"
    end
    on_intel do
      url "https://readtheworld.meta-mind.cn/cli/releases/v2.0.0/rtw_v2.0.0_linux_amd64.tar.gz"
      sha256 "6280c86423cbc6b3cff76f3837023e641b341bb841aba3f42baf40289f8dc5ec"
    end
  end

  def install
    bin.install "rtw"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rtw version")
  end
end
