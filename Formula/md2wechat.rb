class Md2wechat < Formula
  desc "Convert Markdown to WeChat Official Account HTML"
  homepage "https://github.com/geekjourneyx/md2wechat-skill"
  license "proprietary"
  version "3.9.0"

  on_macos do
    on_arm do
      url "https://github.com/geekjourneyx/md2wechat-skill/releases/download/v3.9.0/md2wechat_Darwin_arm64.tar.gz"
      sha256 "65f9208f93f9e8e4fd258d74b6e1c7a93c4ee7399ae702d89ffe22219cbdf327"
    end
    on_intel do
      url "https://github.com/geekjourneyx/md2wechat-skill/releases/download/v3.9.0/md2wechat_Darwin_x86_64.tar.gz"
      sha256 "1e0cdd81bb60520c468253a98f300b17f321bd353015b3557351b9f07735bc1f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/geekjourneyx/md2wechat-skill/releases/download/v3.9.0/md2wechat_Linux_arm64.tar.gz"
      sha256 "96e154240f8b8817786d3855877b66794241c7d9eb5d6722b9d54d1f7e29b359"
    end
    on_intel do
      url "https://github.com/geekjourneyx/md2wechat-skill/releases/download/v3.9.0/md2wechat_Linux_x86_64.tar.gz"
      sha256 "a0da5dbd21c25a5468145cc445ee1b45ef6ffa4bba21b54749fbbe5b3597d453"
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
