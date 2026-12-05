class Drag < Formula
  desc "Drag files out of the terminal (Kitty and iTerm2, via OSC 72)"
  homepage "https://github.com/Paul-Joshy/drag-rs"
  url "https://github.com/Paul-Joshy/drag-rs/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "80e26e4a87517171f834b6be251c4955ae7cf677d82838c50d6b41104860911f"
  license "MIT"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_predicate bin/"drag", :executable?
  end
end
