class Lps < Formula
  desc "Add Content Credentials to PDFs, photos, and videos with Lens Proof Sign"
  homepage "https://github.com/lensproof/lps-cli"
  # Needed: on Linux, brew scans "64" from the arm64 and amd64 archive names.
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.7.0/lps_0.7.0_darwin_arm64.tar.gz"
      sha256 "be1f69b068141d067cec82591f3dd0c586c778d80ec29cdd9a685eddadf4438f"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.7.0/lps_0.7.0_darwin_amd64.tar.gz"
      sha256 "25a8a8e639fad0c2014be95ee1c21755ab2a982a61493287f0ec4281d22f8224"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.7.0/lps_0.7.0_linux_arm64.tar.gz"
      sha256 "9922a042c9921f4075d89b03ef4a6f970f6168a6cc2a52c706d5ce2e4f72941a"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.7.0/lps_0.7.0_linux_amd64.tar.gz"
      sha256 "89a614d037039366d2dddde8913e3c0c2cba1892b93825300dc43091d3d80b19"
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
