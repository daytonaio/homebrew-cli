class Daytona < Formula
  desc "Daytona CLI"
  homepage "https://daytona.io"
  version "2.16.0"
  conflicts_with "daytona-alpha", because: "both install the `daytona` binary"
  conflicts_with "daytona-rc", because: "both install the `daytona` binary"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-arm64"
    sha256 "bff9723cccaa2596903721c2ef3a9b5fa10f573069b5dd53f25505a4a4ec0eef"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-amd64"
    sha256 "4e56d5171a1cc800e1ec415cbb993627c1c8c5eb6b23024e4e2c80c276cd028b"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-amd64"
    sha256 "839a009e3acec2006de2243952ba1e80d285e01841c0b178c340461c71d57119"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-arm64"
    sha256 "af28ebf380e723e3fb43483c29e8b0c588573d3a382be8a2fe1ec8a9d96b2286"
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
