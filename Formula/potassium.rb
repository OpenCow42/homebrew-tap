class Potassium < Formula
  desc "Infomaniak suite command-line client"
  homepage "https://github.com/OpenCow42/tool-releases"
  url "https://github.com/OpenCow42/tool-releases/releases/download/potassium-0.2.0/potassium-0.2.0-macos-universal.zip"
  sha256 "e0a8445e4ce752ee39b99245368db54670b25627e7dcc137275c05952ecd7c37"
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
