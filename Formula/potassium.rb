class Potassium < Formula
  desc "Infomaniak suite command-line client"
  homepage "https://github.com/OpenCow42/tool-releases"
  url "https://github.com/OpenCow42/tool-releases/releases/download/potassium-0.1.0/potassium-0.1.0-macos-universal.zip"
  sha256 "4b0632361fadc0bdaf81a4a9da11864a35db45b7a26ed019fb7b68371daa75b0"
  license :cannot_represent

  def install
    bin.install "bin/pot"
    prefix.install "README.md"
    prefix.install "SOURCE.txt"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pot version --format text").strip
    assert_match "Potassium", shell_output("#{bin}/pot --help")
  end
end
