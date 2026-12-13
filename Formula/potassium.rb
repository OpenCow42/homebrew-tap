class Potassium < Formula
  desc "Infomaniak suite command-line client"
  homepage "https://github.com/OpenCow42/tool-releases"
  url "https://github.com/OpenCow42/tool-releases/releases/download/potassium-0.3.0/potassium-0.3.0-macos-universal.zip"
  sha256 "8e47da31f669696e9bbed9c479eec5e7f8af7567d974f2b0b0d9c1b51be360df"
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
