class Daytona < Formula
  desc "Daytona CLI"
  homepage "https://daytona.io"
  version "2.9.0"
  conflicts_with "daytona-alpha", because: "both install the `daytona` binary"
  conflicts_with "daytona-rc", because: "both install the `daytona` binary"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-arm64"
    sha256 "537e4ef76b83833ae581f45b2a758cb39579604497fcd35bbd58e7b92473d1bc"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-amd64"
    sha256 "6ada9f394dd9e5dcac65bfc6c327d655a5490f1b497c464cf78df7918446d94d"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-amd64"
    sha256 "8c6bd44d2e29808de06b0e6da0d18137b5046ef4e73bccf77a8e63e98a104af8"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-arm64"
    sha256 "339d70089f8a90ddaf6418d0272e5236615cfbbeb0c65e9fa2dcaaf9ff0879bf"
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
