class Daytona < Formula
  desc "Daytona CLI"
  homepage "https://daytona.io"
  version "2.10.0"
  conflicts_with "daytona-alpha", because: "both install the `daytona` binary"
  conflicts_with "daytona-rc", because: "both install the `daytona` binary"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-arm64"
    sha256 "32a3b7a1f77bc5e9be98289af1909a60c1c63c9a318d7efaa99da3ca30711754"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-darwin-amd64"
    sha256 "32cf7e7bfd81df0015c8abb9966b05f28c2753bca34f663ba5a0afa84dae1b9e"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-amd64"
    sha256 "f8733df90e7c2cda455eff26a9d51c52408aebb73f3435355f28220bb3ddb74a"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/daytona/clients/releases/download/v#{version}/daytona-linux-arm64"
    sha256 "a2aca176525bb7865ef2f7a8655bd82a3b601b4b97f2aa0672aa691699a7da20"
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
