class Daytona < Formula
  desc "Daytona CLI"
  homepage "https://daytona.io"
  version "2.5.0"
  conflicts_with "daytona-alpha", because: "both install the `daytona` binary"
  conflicts_with "daytona-rc", because: "both install the `daytona` binary"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-arm64"
    sha256 "04d47f3e7fc2e759c53f1e54613b74059c6b47eb4cd1dc0463b9c165e6f6e2bf"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-amd64"
    sha256 "eb020d75c8efc4cdba3fccefce2cf57c7f1312c1b7a745e36d209a03904ee55c"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-amd64"
    sha256 "ff495e77f59617e106b78548eaf1fb6d3ded169f49f3691164c5b5eea3c0cd25"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-arm64"
    sha256 "d024e4a2d902ee4ba80add594238f9f6bc4a1ad72eb4fc0b52fa66a7b2fb84e1"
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
