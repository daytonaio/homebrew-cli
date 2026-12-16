class Daytona < Formula
  desc "Daytona CLI"
  homepage "https://daytona.io"
  version "2.14.0"
  conflicts_with "daytona-alpha", because: "both install the `daytona` binary"
  conflicts_with "daytona-rc", because: "both install the `daytona` binary"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-arm64"
    sha256 "a289d776bc03dd62c1103fc20bfd59e4dfebaff8fc2d7ae6ec45f708ffc7c858"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-amd64"
    sha256 "955293af443440671fda13532f8edf8703bea5d4544e937d3574e8e1de129b06"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-amd64"
    sha256 "32a0663ba4fdc0c8d481926d9457355159fec60c33adc9d960a76d270238469a"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-arm64"
    sha256 "15ac5a43907cbde775af3ccb35b32ac5a0ecb93f73610fd704df487ed6798e20"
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
