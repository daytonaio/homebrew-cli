class Daytona < Formula
  desc "Daytona CLI"
  homepage "https://daytona.io"
  version "2.7.0"
  conflicts_with "daytona-alpha", because: "both install the `daytona` binary"
  conflicts_with "daytona-rc", because: "both install the `daytona` binary"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-arm64"
    sha256 "e7b1ec19544cb57e0c8e76df7cebe87a398848bc2adff4a4d3c58c137ea4e10f"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-amd64"
    sha256 "b26bf2b4ebfe86dd3916dd9feb95a98ba76b6d0084699c9182cdf84aad2a939f"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-amd64"
    sha256 "6a6676605e5e2c21e3d91cb6085f311dcd62298fe4afb8cd2820aa331343f4bf"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-arm64"
    sha256 "d6dc999099c78798ba854aa98d1fde18d15c00d170b22ff7497cd7028072bc32"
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
