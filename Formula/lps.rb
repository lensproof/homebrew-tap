class Lps < Formula
  desc "Add Content Credentials to PDFs, photos, and videos with Lens Proof Sign"
  homepage "https://github.com/lensproof/lps-cli"
  # Needed: on Linux, brew scans "64" from the arm64 and amd64 archive names.
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.1.1/lps_0.1.1_darwin_arm64.tar.gz"
      sha256 "b309cd529303ca571751ef6dcde4bd497ca3929582c76843d64368cee4e8054d"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.1.1/lps_0.1.1_darwin_amd64.tar.gz"
      sha256 "cf0f674ca56fd2c3e6cf1ed47c4b6755a171d95385a662149c723dd2e9a3db66"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.1.1/lps_0.1.1_linux_arm64.tar.gz"
      sha256 "64790606063b004a8ce8ce0764794ca47998d92c5fa93a0b4f016fef249a5f48"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.1.1/lps_0.1.1_linux_amd64.tar.gz"
      sha256 "c566d85d368f5800311d5b563d9431f2cddc6b8bd087377e8befbd332e34cc17"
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
