class Lps < Formula
  desc "Add Content Credentials to PDFs, photos, and videos with Lens Proof Sign"
  homepage "https://github.com/lensproof/lps-cli"
  # Needed: on Linux, brew scans "64" from the arm64 and amd64 archive names.
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.2.1/lps_0.2.1_darwin_arm64.tar.gz"
      sha256 "d1171ec4f3bcbcbe6e79c1a60caec26ab150f39e28e71821404bee86b806bf49"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.2.1/lps_0.2.1_darwin_amd64.tar.gz"
      sha256 "158f8ba546d432f79b519ab32babbac1777ae7678608b97dd80110981382064a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.2.1/lps_0.2.1_linux_arm64.tar.gz"
      sha256 "49e6af25dbd1a9f6d2b636c118921260fb4de2a0b870b96aa51215e6840a734b"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.2.1/lps_0.2.1_linux_amd64.tar.gz"
      sha256 "46f47476c6a9fb85d533dbdd6e1aba4b6904cb9d7a4183ea4e72eaaa88728ded"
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
