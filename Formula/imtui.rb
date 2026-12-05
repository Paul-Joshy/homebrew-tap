class Imtui < Formula
  desc "Minimal Immich client for the terminal, with real-pixel photo previews"
  homepage "https://github.com/Paul-Joshy/imtui"
  url "https://github.com/Paul-Joshy/imtui/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "3483405120889491eae783232ee5b0b66da53be015ffa7122c6cc5aa67f6cb9f"
  license "MIT"

  depends_on "go" => :build
  depends_on "chafa"

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  def caveats
    <<~EOS
      Create ~/.config/imtui/config.toml with your server and an API key:
        server_url = "http://localhost:2283"
        api_key    = "your-immich-api-key"
    EOS
  end

  test do
    assert_predicate bin/"imtui", :executable?
  end
end
