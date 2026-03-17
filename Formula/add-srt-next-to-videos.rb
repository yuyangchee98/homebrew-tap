class AddSrtNextToVideos < Formula
  desc "Generate .srt subtitle files next to video files using local MLX Whisper"
  homepage "https://github.com/yuyangchee98/add-srt-next-to-videos"
  url "https://files.pythonhosted.org/packages/f9/e9/16bb69531c7f9e8a9725ca16482036e76d974c8be4b79a1caa7595ec69ae/add_srt_next_to_videos-0.1.2.tar.gz"
  sha256 "4dda34bd6e7151fe0abe3c7c7b901c700d6bc44f34e4b6aceda87ffbc4913ad7"
  license "MIT"

  depends_on "pipx"
  depends_on :macos

  def install
    system "pipx", "install", "add-srt-next-to-videos==#{version}",
           "--pip-args=--no-cache-dir"
    bin.install_symlink Dir["#{HOMEBREW_PREFIX}/bin/add-srt-next-to-videos"]
  end

  test do
    assert_match "usage", shell_output("#{bin}/add-srt-next-to-videos -h")
  end
end
