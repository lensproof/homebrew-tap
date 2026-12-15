class Lps < Formula
  desc "Add Content Credentials to PDFs, photos, and videos with Lens Proof Sign"
  homepage "https://github.com/lensproof/lps-cli"
  # Needed: on Linux, brew scans "64" from the arm64 and amd64 archive names.
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.1.0/lps_0.1.0_darwin_arm64.tar.gz"
      sha256 "f7ed5a1f575e411f07cff3423b10e43f507a32c3092d46692c62280623ef325c"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.1.0/lps_0.1.0_darwin_amd64.tar.gz"
      sha256 "5fbdd9dbb0fe7f99b8fedf300519bb19874043615617a53ee4b7ab0d266dd1ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.1.0/lps_0.1.0_linux_arm64.tar.gz"
      sha256 "bd389107f3b651816fedb453c5becbbb2739d794f2b706e74afcb2c77cf21de1"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.1.0/lps_0.1.0_linux_amd64.tar.gz"
      sha256 "4f3d447983e81fe0c515d020f4df969298daf1671423e05d6af1d8b5f66b5cbf"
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
