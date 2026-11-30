class Daytona < Formula
  desc "Daytona CLI"
  homepage "https://daytona.io"
  version "2.4.0"
  conflicts_with "daytona-alpha", because: "both install the `daytona` binary"
  conflicts_with "daytona-rc", because: "both install the `daytona` binary"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-arm64"
    sha256 "a4eff028bb15b99e18d70dc31e6244060bed88359fd5c18d0e2e6316d3951138"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-amd64"
    sha256 "005a046fd0ab8c1f4f27b49966e76b9a302c178f994d49ebe5c2bac3d40bffb4"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-amd64"
    sha256 "be54e44b7988a17df7e6d1e797ed23f9adfbcdf726e307ccd7139897eed4c85c"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-arm64"
    sha256 "8b4ef357874f5a7e338e7cb1900e771e5c8e5cd38fea1a1244426f809762ab68"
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
