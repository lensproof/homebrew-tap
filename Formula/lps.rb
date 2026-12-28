class Lps < Formula
  desc "Add Content Credentials to PDFs, photos, and videos with Lens Proof Sign"
  homepage "https://github.com/lensproof/lps-cli"
  # Needed: on Linux, brew scans "64" from the arm64 and amd64 archive names.
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.8.0/lps_0.8.0_darwin_arm64.tar.gz"
      sha256 "42a2e70bd3413e1258086868801fdf3c6edac1e7cf8c384180954d8e0425fdf2"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.8.0/lps_0.8.0_darwin_amd64.tar.gz"
      sha256 "dedb5a5d79a95b4a5bbdde1dbb001b494298391b8924b63c0266640eca0d2d1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.8.0/lps_0.8.0_linux_arm64.tar.gz"
      sha256 "8b68cf12a619559f064e0f635d8add2a7d23dbb1050d684aecd693cf94bea175"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.8.0/lps_0.8.0_linux_amd64.tar.gz"
      sha256 "1fd9796641e8158cdec0ad97bf16f28a9faaeb6110bd224a5d4c5cdc9112b233"
    end
  end

  def install
    bin.install "lps"
  end

  test do
    assert_equal "lps v#{version}", shell_output("#{bin}/lps --version").strip
    assert_match "image/jpeg", shell_output("#{bin}/lps formats")
  end
end
