class Md2wechat < Formula
  desc "Convert Markdown to WeChat Official Account HTML"
  homepage "https://github.com/geekjourneyx/md2wechat-skill"
  license "proprietary"
  version "3.10.0"

  on_macos do
    on_arm do
      url "https://github.com/geekjourneyx/md2wechat-skill/releases/download/v3.10.0/md2wechat_Darwin_arm64.tar.gz"
      sha256 "656fd19430ffe9c2caae019f2ea66db4d1adf3744d74438432dbed3ce9200516"
    end
    on_intel do
      url "https://github.com/geekjourneyx/md2wechat-skill/releases/download/v3.10.0/md2wechat_Darwin_x86_64.tar.gz"
      sha256 "bea429108ee72a8325c73f64f650c852950eec7b057d96a5be31c186d8188e14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/geekjourneyx/md2wechat-skill/releases/download/v3.10.0/md2wechat_Linux_arm64.tar.gz"
      sha256 "a9e42486eadb76f7bf68752fc4160aeb5e90dda73039ce1583fe31f416d7bff7"
    end
    on_intel do
      url "https://github.com/geekjourneyx/md2wechat-skill/releases/download/v3.10.0/md2wechat_Linux_x86_64.tar.gz"
      sha256 "2d7f67230a6688ba591dd79e610665a51a540a6dd3aab5e74538c6b2fbcb29a9"
    end
  end

  def install
    bin.install "md2wechat"
  end

  test do
    require "json"

    payload = JSON.parse(shell_output("#{bin}/md2wechat version --json"))
    assert_equal version.to_s, payload.fetch("data").fetch("version")
  end
end
