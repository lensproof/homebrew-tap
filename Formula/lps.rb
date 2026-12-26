class Lps < Formula
  desc "Add Content Credentials to PDFs, photos, and videos with Lens Proof Sign"
  homepage "https://github.com/lensproof/lps-cli"
  # Needed: on Linux, brew scans "64" from the arm64 and amd64 archive names.
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.2.2/lps_0.2.2_darwin_arm64.tar.gz"
      sha256 "88fbe6963ed303b2e881ad1eef13c1c13dad72c1c4836d72da256c7392eb0697"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.2.2/lps_0.2.2_darwin_amd64.tar.gz"
      sha256 "09a02fe41a5d6cdefde5121bb34f4504ee941cae26da69c8ad4d1e596e217cce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.2.2/lps_0.2.2_linux_arm64.tar.gz"
      sha256 "eb17af387785d57a7b83620c75a943cd09dee2cb61cacdcc688828dc1a99cfca"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.2.2/lps_0.2.2_linux_amd64.tar.gz"
      sha256 "c66335b4957f9df09e932f290d5a6d89def33124335a0e3155caefb8677cd232"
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
