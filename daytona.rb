class Daytona < Formula
  desc "Daytona CLI"
  homepage "https://daytona.io"
  version "2.8.0"
  conflicts_with "daytona-alpha", because: "both install the `daytona` binary"
  conflicts_with "daytona-rc", because: "both install the `daytona` binary"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-arm64"
    sha256 "be2043a47a7b6dc4c99137b82b18c5d287765efa8dd169a246c1f9eaf3612003"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-amd64"
    sha256 "cda0eff9ccdd9357019c3624ffeb3a4c41ab32bcb1444516c26189c3c1b6b48f"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-amd64"
    sha256 "8610b41ddf676206df170a15a12764f049b9f99d853b00044e29825b00d8cb67"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-arm64"
    sha256 "20be639c55626d4eae3ea68b9a97e71369b90d02c796136907ebbcc2fa91afc0"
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
