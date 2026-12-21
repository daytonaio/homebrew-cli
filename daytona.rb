class Daytona < Formula
  desc "Daytona CLI"
  homepage "https://daytona.io"
  version "2.18.0"
  conflicts_with "daytona-alpha", because: "both install the `daytona` binary"
  conflicts_with "daytona-rc", because: "both install the `daytona` binary"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-arm64"
    sha256 "1b0a2428123a0bcc5579fe08dc87af871f500c013c6cfd1118dac5cab28ef188"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-amd64"
    sha256 "a8560e14f46a81cbe549331edd6af4025c30ee1fab948598513db8f8ce77f5ac"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-amd64"
    sha256 "481efa1743f203efe11c1b884f8b75d4c3c38a8ff169c1082600b0c29d83065d"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-arm64"
    sha256 "5edcbcad0c4ff9ed54a3eaa5615c5dab1d3d313f31291a465b07d239569c2941"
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
