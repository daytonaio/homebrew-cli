class Daytona < Formula
  desc "Daytona CLI"
  homepage "https://daytona.io"
  version "2.22.0"
  conflicts_with "daytona-alpha", because: "both install the `daytona` binary"
  conflicts_with "daytona-rc", because: "both install the `daytona` binary"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-arm64"
    sha256 "e4cc40398708faeeab52bb9290c4a235e1b5f29a1bb38869d8a1d2eb46f291ab"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-amd64"
    sha256 "3dfefca420c249a68178e61950e0ac342bc261c0c869d396f817411a03b30eb3"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-amd64"
    sha256 "bca1015dcddf2e2314bb9aa4160a041012ee4286480053c92266890e0096e872"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-arm64"
    sha256 "5d910112c71b8c589734f4f2ea0cc3d7499a674f8bc82237f1e6d8b024dde563"
  else
    odie "Unsupported OS/ARCH combination"
  end

  def install
    bin.install "daytona-#{OS.mac? ? "darwin" : "linux"}-#{Hardware::CPU.intel? ? "amd64" : "arm64"}" => "daytona"
  end

  test do
    system "#{bin}/daytona", "version"
  end
end
