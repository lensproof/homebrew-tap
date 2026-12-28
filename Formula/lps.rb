class Lps < Formula
  desc "Add Content Credentials to PDFs, photos, and videos with Lens Proof Sign"
  homepage "https://github.com/lensproof/lps-cli"
  # Needed: on Linux, brew scans "64" from the arm64 and amd64 archive names.
  version "0.7.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.7.3/lps_0.7.3_darwin_arm64.tar.gz"
      sha256 "c3ee16b7fc14fba265c209d39ede8e4286795d0abc8405b0868a49ac20db0411"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.7.3/lps_0.7.3_darwin_amd64.tar.gz"
      sha256 "34f9693636e61acdaf41f2e6d48c0e978b5ffb5293376ea48d1305309573d417"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.7.3/lps_0.7.3_linux_arm64.tar.gz"
      sha256 "5e4c3bb0d2f3692a919511ad9f671f932ff682a6dc3c89b731a12f6daa30fcb2"
    end
    on_intel do
      url "https://github.com/lensproof/lps-cli/releases/download/v0.7.3/lps_0.7.3_linux_amd64.tar.gz"
      sha256 "45de2116b8f4b6471a41858383ecd46d994fa5d8a5f752504295bd9ac317ef7a"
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
