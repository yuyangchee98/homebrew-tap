class AddSrtNextToVideos < Formula
  desc "Generate .srt subtitle files next to video files using local MLX Whisper"
  homepage "https://github.com/yuyangchee98/add-srt-next-to-videos"
  url "https://files.pythonhosted.org/packages/b3/6f/096d9fa48728ccd7ca3589fe31c36b16a20de4659e47fba7b2a0c50d8563/add_srt_next_to_videos-0.1.0.tar.gz"
  sha256 "287fad031d801a5bc7307c0b2674be431c0ef729e4fbd6b7c4040a1bdca7cc6e"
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
