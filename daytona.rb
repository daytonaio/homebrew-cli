class Daytona < Formula
  desc "Daytona CLI"
  homepage "https://daytona.io"
  version "2.15.0"
  conflicts_with "daytona-alpha", because: "both install the `daytona` binary"
  conflicts_with "daytona-rc", because: "both install the `daytona` binary"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-arm64"
    sha256 "f3d08b14db00abf7c9c4ce997e43bcb6e06334ff9fae50fecf2ea22f9bb4098e"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-amd64"
    sha256 "efea3e8e9b5ff8d089368743680a9ec5ecc14fb34ea633c85b857db18370a646"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-amd64"
    sha256 "bf8b80ad7b75e47e6d3aeacf4d814546fd334686a5aa92737c1cadd24be2581f"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-arm64"
    sha256 "56a6dc7b62b472bc175ef67890c97d14aacb0a2ac7deaa7040ab566f6766c87b"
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
