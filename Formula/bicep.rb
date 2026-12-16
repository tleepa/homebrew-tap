class Bicep < Formula
  desc "Declarative language for describing and deploying Azure resources"
  homepage "https://github.com/Azure/bicep"
  # version "0.50.24"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
  end

  if OS.mac?
    url "https://github.com/Azure/bicep/releases/download/v0.50.24/bicep-osx-arm64"
    sha256 "73ad379452de172d53c552efd2c5352bd544fe375c03c4d76e38729646e4cd71"
  end

  if OS.linux?
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/Azure/bicep/releases/download/v0.50.24/bicep-linux-x64"
      sha256 "34ed5bae619f0f3ed2a131ea8b297a4a7236ca848ff31118a36732b52885a01f"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/Azure/bicep/releases/download/v0.50.24/bicep-linux-arm64"
      sha256 "d14c0eca310fba0e57215b8b36c00f8e7bdd08cff82ed7ab30a749effc971f7d"
    end
  end

  def install
    bin.install "bicep-osx-#{Hardware::CPU.arch}" => "bicep" if OS.mac?
    bin.install "bicep-linux-#{Hardware::CPU.arch}".sub("x86_64", "x64") => "bicep" if OS.linux?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bicep --version")
  end
end
