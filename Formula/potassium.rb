class Potassium < Formula
  desc "Infomaniak suite command-line client"
  homepage "https://github.com/OpenCow42/tool-releases"
  url "https://github.com/OpenCow42/tool-releases/releases/download/potassium-0.4.0/potassium-0.4.0-macos-universal.zip"
  sha256 "d304004ffeaedeb3864f9559d0c28ab9ebcff6cdb74263e3400d197adad1e79e"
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
