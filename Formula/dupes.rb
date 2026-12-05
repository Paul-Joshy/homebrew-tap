class Dupes < Formula
  desc "Find duplicate files and clean them up safely (Trash-based, checksum-verified)"
  homepage "https://github.com/Paul-Joshy/dupes"
  url "https://github.com/Paul-Joshy/dupes/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "caffa1e5abe321f3cec7e9ac3adc09cc288b188d29d6e2d0c4d1c79c584c1cc8"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "dupes 0.1.0", shell_output("#{bin}/dupes --version")
  end
end
