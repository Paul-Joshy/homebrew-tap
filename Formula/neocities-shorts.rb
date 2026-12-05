class NeocitiesShorts < Formula
  desc "Post a status, a short thought or a photo to your Neocities site from the terminal"
  homepage "https://github.com/Paul-Joshy/neocities-shorts"
  url "https://github.com/Paul-Joshy/neocities-shorts/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "c0c771fe53a66a2ef9897d19654a96f200d59886af88b28e921696592f6c1fd8"
  license "MIT"

  depends_on "imagemagick"
  depends_on "imagesnap"
  depends_on :macos
  depends_on "python@3.13"

  def install
    libexec.install Dir["*"]
    %w[status thought ss cam].each { |cmd| bin.install_symlink libexec/cmd }
  end

  def caveats
    <<~EOS
      Put your site and Neocities API key in ~/.config/neocities-shorts/config:
        SITE_URL=https://yoursite.neocities.org/
        NEOCITIES_API_KEY=...
      (chmod 600 it.) Commands: status, thought, ss (screenshot), cam (webcam).
    EOS
  end

  test do
    assert_predicate bin/"status", :executable?
  end
end
