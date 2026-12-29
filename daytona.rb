class Daytona < Formula
  desc "Daytona CLI"
  homepage "https://daytona.io"
  version "2.21.0"
  conflicts_with "daytona-alpha", because: "both install the `daytona` binary"
  conflicts_with "daytona-rc", because: "both install the `daytona` binary"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-arm64"
    sha256 "64a988ca90953823866c11ad012224309139a1e2516c6b0b72da4384fbb7edef"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-amd64"
    sha256 "752e09f2ec41c4667640c6697e229508d7ae8a11049e6b63f6f2f7269450a6b4"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-amd64"
    sha256 "920fc48eddacf6f6d1cf6e83ed89b0fefaebddbc3639502c825ef67bb2555be8"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-arm64"
    sha256 "e2afd20def071d3e64d48ba1daff3e5016778c293ce1c1da63feb32e2e424cd1"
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
