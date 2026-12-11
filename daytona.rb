class Daytona < Formula
  desc "Daytona CLI"
  homepage "https://daytona.io"
  version "2.12.0"
  conflicts_with "daytona-alpha", because: "both install the `daytona` binary"
  conflicts_with "daytona-rc", because: "both install the `daytona` binary"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-arm64"
    sha256 "b1ec3cadaec2149fc73da6e54ebde52c6a2429c6477d075257a6e09565f1ccd4"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-amd64"
    sha256 "14ee825efcf28ac357714633bba7d7d8fa3dc6f17af144c3d34e6f436a770463"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-amd64"
    sha256 "20000976c7dc3cae94f038b618cfc7a874b77f0ba30f6c6058f3e201479bb008"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-arm64"
    sha256 "39c9a1945109db8ae520a89cc551834d54ebecf9c4d93949f89a97c9b325353e"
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
