class Trim < Formula
  desc "Cut a clip out of any YouTube/Twitch/Vimeo link without downloading the whole video"
  homepage "https://github.com/Paul-Joshy/trim"
  url "https://github.com/Paul-Joshy/trim/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "fb9ed5bdfe56372ffaf2785a14fb52377dacef7041ad6a1ae6be66b278385848"
  license "MIT"

  depends_on "ffmpeg"
  depends_on "yt-dlp"

  def install
    bin.install "trim"
    (bin/"louder").write <<~SH
      #!/bin/sh
      exec "#{bin}/trim" louder "$@"
    SH
  end

  test do
    assert_match "cut a clip", shell_output("#{bin}/trim --help")
  end
end
