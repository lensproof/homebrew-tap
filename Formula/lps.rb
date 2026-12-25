class Lps < Formula
  desc "Add Content Credentials to PDFs, photos, and videos with Lens Proof Sign"
  homepage "https://github.com/lensproof/lps-cli"
  # Needed: on Linux, brew scans "64" from the arm64 and amd64 archive names.
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.2.0/lps_0.2.0_darwin_arm64.tar.gz"
      sha256 "3c2268dad5429d2e4ac37b70a5574ff5f8b387a2e1d055c37e929969696c7d7d"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.2.0/lps_0.2.0_darwin_amd64.tar.gz"
      sha256 "857b125c9ed13f3ce64e9784150b582f0fd88d229f9acc85b5ac703e50d9f9cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.2.0/lps_0.2.0_linux_arm64.tar.gz"
      sha256 "e77c09dacf941f32d08b3ccac31b30c055eed2cdbd2ea9b44026729e5de15cde"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.2.0/lps_0.2.0_linux_amd64.tar.gz"
      sha256 "ca8b4f2a59815d8bcc945a86a196c2b9f3d1e1e012a9c70dfce9a1797b7a72e1"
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
