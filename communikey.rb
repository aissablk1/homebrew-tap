class Communikey < Formula
  desc "Bus de messagerie inter-agents pour CLI (state-aware, chiffré, zéro dépendance)"
  homepage "https://communikey.dev"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/aissablk1/communikey/releases/download/v0.3.0/communikey_darwin_amd64.tar.gz"
      sha256 "28b0d85ca99a00ce18b2ea8c453b4bf9cf7c46206bb75e2f8fa8b487dc59b0cf"
    end
    on_arm do
      url "https://github.com/aissablk1/communikey/releases/download/v0.3.0/communikey_darwin_arm64.tar.gz"
      sha256 "3d3879a86e60c709aaa0237a5197e6114fd66aba972662a985c7f40556a44308"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aissablk1/communikey/releases/download/v0.3.0/communikey_linux_amd64.tar.gz"
      sha256 "c1e24b9d79d5aab6bdbd96b292f2ae9f96664c932044bb11787d6e06415cd679"
    end
    on_arm do
      url "https://github.com/aissablk1/communikey/releases/download/v0.3.0/communikey_linux_arm64.tar.gz"
      sha256 "367d2847fe489d631ddfb0dd2e51fb4b620e5294e1b9d50437e8c3749c09e18d"
    end
  end

  def install
    bin.install "communikey"
  end

  test do
    system "#{bin}/communikey", "help"
  end
end
