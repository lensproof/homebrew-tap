class Lps < Formula
  desc "Add Content Credentials to PDFs, photos, and videos with Lens Proof Sign"
  homepage "https://github.com/lensproof/lps-cli"
  # Needed: on Linux, brew scans "64" from the arm64 and amd64 archive names.
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.6.0/lps_0.6.0_darwin_arm64.tar.gz"
      sha256 "20f542f2f9083eb82d45e898cde9e3568b0afaeb455ba9cf0783e3c348386e97"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.6.0/lps_0.6.0_darwin_amd64.tar.gz"
      sha256 "29301f674468d691c9fe630bf1c6ee250022b9139b746addd7f06dd97b9c6e14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.6.0/lps_0.6.0_linux_arm64.tar.gz"
      sha256 "1eb7c29d9e19d6cffe0434dcb197cf47e8a8ec2510f4c440b55bd3adafc21d73"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.6.0/lps_0.6.0_linux_amd64.tar.gz"
      sha256 "2a86c10cf61c9a3e4ba16c825d08792d1dd9b06b102d822c725f2c3528509c4f"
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
