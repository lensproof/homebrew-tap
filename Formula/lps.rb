class Lps < Formula
  desc "Add Content Credentials to PDFs, photos, and videos with Lens Proof Sign"
  homepage "https://github.com/lensproof/lps-cli"
  # Needed: on Linux, brew scans "64" from the arm64 and amd64 archive names.
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.4.0/lps_0.4.0_darwin_arm64.tar.gz"
      sha256 "b9fbf67765dc2cb60f5933c133a52aacb6292e8945d319651e48766fd8e44a69"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.4.0/lps_0.4.0_darwin_amd64.tar.gz"
      sha256 "8960f732e381fcf345826c3973b16f79b5068116ada3c1c5ac91d0160b8fe17f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.4.0/lps_0.4.0_linux_arm64.tar.gz"
      sha256 "d7f91fb2fc4a38f39ca51af7e88b2baf9f50686783810637868dcba3354854f5"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.4.0/lps_0.4.0_linux_amd64.tar.gz"
      sha256 "07ecdf13f3c5e85d25a9a6df29b686923a39e37a1d7e571eb0112690e85dbdb1"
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
