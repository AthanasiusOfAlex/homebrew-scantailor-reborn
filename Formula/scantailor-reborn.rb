class ScantailorReborn < Formula
  desc "Clean up scanned books into uniform, searchable black-and-white PDFs"
  homepage "https://github.com/AthanasiusOfAlex/ScanTailorReborn"
  url "https://github.com/AthanasiusOfAlex/ScanTailorReborn/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "106d8a575cb40ac15a794a58e5658053e8cc1e252b4fd3d68d5ea245ff52330b"
  license "MIT"

  depends_on xcode: ["16.0", :build]
  depends_on macos: :sonoma
  depends_on "tesseract"

  def install
    # Swift 6.4's build system runs the C compiler with an empty environment, in which
    # Homebrew's `clang` shim refuses to start. Without CC, SwiftPM uses the toolchain's clang.
    ENV.delete("CC")
    system "swift", "build", "--disable-sandbox", "-c", "release"
    bin.install ".build/release/scantailor-reborn-cli"
  end

  test do
    assert_match "scantailor-reborn-cli", shell_output("#{bin}/scantailor-reborn-cli --help")
  end
end
