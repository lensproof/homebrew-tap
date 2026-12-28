class Lps < Formula
  desc "Add Content Credentials to PDFs, photos, and videos with Lens Proof Sign"
  homepage "https://github.com/lensproof/lps-cli"
  # Needed: on Linux, brew scans "64" from the arm64 and amd64 archive names.
  version "0.7.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.7.2/lps_0.7.2_darwin_arm64.tar.gz"
      sha256 "bbf53e538e3e0f1224fc9fa3b85296411e52806736463bcd11676b37efa97b6b"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.7.2/lps_0.7.2_darwin_amd64.tar.gz"
      sha256 "2207c7a897acc6a522fefa9248dbaabae346f44efe117d76203e0fee30b40e3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.7.2/lps_0.7.2_linux_arm64.tar.gz"
      sha256 "d96d0ac4a091306e29cdd497bb17e07292f469069d305bf27ebd79e95d2a67cb"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.7.2/lps_0.7.2_linux_amd64.tar.gz"
      sha256 "179ed609fea95776648b6b4a3fe659af2238ff55a5795e80c684ebbb9051d6bf"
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
