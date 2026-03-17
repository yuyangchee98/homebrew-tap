class AddSrtNextToVideos < Formula
  desc "Generate .srt subtitle files next to video files using local MLX Whisper"
  homepage "https://github.com/yuyangchee98/add-srt-next-to-videos"
  url "https://files.pythonhosted.org/packages/d2/9c/d315bc586ecdf65dc2c39bc1232470820d5484207bfd1872fe6e9d207c42/add_srt_next_to_videos-0.1.1.tar.gz"
  sha256 "9851f69a04ac51c1a647326b24e786a104e7a84b3375a3c739a8374fa875c33d"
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
