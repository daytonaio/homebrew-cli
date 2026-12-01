class Daytona < Formula
  desc "Daytona CLI"
  homepage "https://daytona.io"
  version "2.4.1"
  conflicts_with "daytona-alpha", because: "both install the `daytona` binary"
  conflicts_with "daytona-rc", because: "both install the `daytona` binary"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-arm64"
    sha256 "ae59d33be0d5863417e839ebb0f54b5b74e22ce59e8820960c974abc9ab8750e"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-amd64"
    sha256 "ffd9dfd0616f9ff5ca2289a6d77a264e80bbd9295436dd83c2ec08ff326b76a2"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-amd64"
    sha256 "a6558b96347d7c816b92ade1b5a4baab05cc595f3fc8a0ca07172cc463d61487"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-arm64"
    sha256 "7c7f9d7a5f3ef0981eabe0206d005ed97ed25909db1fb35a34c2d5b67a832cc4"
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
