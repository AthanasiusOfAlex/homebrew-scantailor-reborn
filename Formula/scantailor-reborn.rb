class ScantailorReborn < Formula
  desc "Clean up scanned books into uniform, searchable black-and-white PDFs"
  homepage "https://github.com/AthanasiusOfAlex/ScanTailorReborn"
  url "https://github.com/AthanasiusOfAlex/ScanTailorReborn/archive/refs/tags/v1.1.2.tar.gz"
  sha256 "ff8bc9f817fea15a1218404db58c8477255f760869dd036a56bbbf3c43a57abf"
  license "MIT"

  depends_on xcode: ["16.0", :build]
  depends_on macos: :sonoma
  depends_on "tesseract"

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"
    bin.install ".build/release/scantailor-reborn-cli"
  end

  test do
    assert_match "scantailor-reborn-cli", shell_output("#{bin}/scantailor-reborn-cli --help")
  end
end
