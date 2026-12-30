class Daytona < Formula
  desc "Daytona CLI"
  homepage "https://daytona.io"
  version "2.23.0"
  conflicts_with "daytona-alpha", because: "both install the `daytona` binary"
  conflicts_with "daytona-rc", because: "both install the `daytona` binary"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-arm64"
    sha256 "7bfec378ad9dda690094517abda6a717c4538bc0775841666bd27a0640c929b8"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-amd64"
    sha256 "49eee2ec271a2940bb4ee5f2a44ff2f4c5869e4692985c58c091fe3972e6d687"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-amd64"
    sha256 "f406eac1a4855ac92ddf1f8b0209bdced04aa59e39af1e2846ea6f366dc8e7c6"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-arm64"
    sha256 "73c37203f3b10a7cdb9114f5f9d291a2e8d2ee7606a97604cf029a34f265e3f9"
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
