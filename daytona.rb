class Daytona < Formula
  desc "Daytona CLI"
  homepage "https://daytona.io"
  version "2.13.0"
  conflicts_with "daytona-alpha", because: "both install the `daytona` binary"
  conflicts_with "daytona-rc", because: "both install the `daytona` binary"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-arm64"
    sha256 "f4c1b57396a83ecc954ff76f81b73b583544f0789a476268fdafc9abe6927fec"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-amd64"
    sha256 "48a153a983c22f28c2d04643aa6ff483c3eec9e4b30d30b26e83179d3d95fcdb"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-amd64"
    sha256 "576d082436dd5dd7bcfb4f7216be042212974204c0b13bda32d7293616d18f6b"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-arm64"
    sha256 "977d56c5d063738ce848382ade94a6b8d31f8c045911c2a17a37e327ecf70d59"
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
