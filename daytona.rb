class Daytona < Formula
  desc "Daytona CLI"
  homepage "https://daytona.io"
  version "2.20.0"
  conflicts_with "daytona-alpha", because: "both install the `daytona` binary"
  conflicts_with "daytona-rc", because: "both install the `daytona` binary"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-arm64"
    sha256 "da1455dccf065e2c36d4aa893c71e6b959495fff87cc81925c38ef64c9025cfe"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-amd64"
    sha256 "254dd1926e879d6dda55cb8807f2af1cd41dd9a49077764ad92785e3d21419b2"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-amd64"
    sha256 "d5f6e45419bf6e1aebda594ebee24e285375e78043f42d37012ad00c78880eb6"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-arm64"
    sha256 "b59ca28ddf048757f1d2af5912cc56e91629f69a28e4855ee614fef3f92e51b2"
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
