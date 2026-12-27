class Lps < Formula
  desc "Add Content Credentials to PDFs, photos, and videos with Lens Proof Sign"
  homepage "https://github.com/lensproof/lps-cli"
  # Needed: on Linux, brew scans "64" from the arm64 and amd64 archive names.
  version "0.7.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.7.1/lps_0.7.1_darwin_arm64.tar.gz"
      sha256 "2a7c4accf1bdeea890622730c1a32dc089699d730c1123de729b6b9468dae8ed"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.7.1/lps_0.7.1_darwin_amd64.tar.gz"
      sha256 "c28628fbb70ffc2de5fa5bff8319250f92b761808ae50cd3a78184e107f877d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.7.1/lps_0.7.1_linux_arm64.tar.gz"
      sha256 "54267c22ffe41ef677c0c69185b29b7daf9079c995cb260b6686a5ba6b93a507"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.7.1/lps_0.7.1_linux_amd64.tar.gz"
      sha256 "246f4a1209fc9fe4e074f9a9ad5552ba6d0a4487ff0536396039431c5c1a111d"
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
