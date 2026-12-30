class Daytona < Formula
  desc "Daytona CLI"
  homepage "https://daytona.io"
  version "2.24.0"
  conflicts_with "daytona-alpha", because: "both install the `daytona` binary"
  conflicts_with "daytona-rc", because: "both install the `daytona` binary"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-arm64"
    sha256 "c473b0e889e6cce97b97da51bbb3225a490cea7c534b4c6f7e501730a9ced6e0"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-amd64"
    sha256 "8df2c2f13b9e84e1ddb5e6ee4f8a36b974c15b211085efade9450d136d136a31"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-amd64"
    sha256 "0022ec8e6cad373fd0eaad6c6c8ca3cb62df17f0cef6047c4c189888b926b949"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-arm64"
    sha256 "de58d004ceb79ca81974850b26c5a17620bebd8bfb9f23ecafa4ddb08d203c01"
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
