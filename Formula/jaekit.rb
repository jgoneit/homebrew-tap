class Jaekit < Formula
  desc "Seal Core (ha) and Spar (spar): recorded completion for coding-agent goals"
  homepage "https://github.com/jgoneit/jaekit"
  version "0.1.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jgoneit/jaekit/releases/download/v0.1.9/ha_0.1.9_darwin_arm64.tar.gz"
      sha256 "a9fd573ce3edfb8c7fefb371093bcc28da7acae876cbea6bd08a7ed755346526"
    end
    on_intel do
      url "https://github.com/jgoneit/jaekit/releases/download/v0.1.9/ha_0.1.9_darwin_amd64.tar.gz"
      sha256 "1c3a4f97e9c4145ebc6b27ebf8ca86b4ff6a079973f71a6975f81961a84dc6b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jgoneit/jaekit/releases/download/v0.1.9/ha_0.1.9_linux_arm64.tar.gz"
      sha256 "7568b84b64c964fbb08e0674cb8cb1ac3095def5f1fd197a8cfb56cfede91967"
    end
    on_intel do
      url "https://github.com/jgoneit/jaekit/releases/download/v0.1.9/ha_0.1.9_linux_amd64.tar.gz"
      sha256 "80390a211c0e00c0e836fb6fe9fef8dce64731ef6b97d8a52416c4666cce5f55"
    end
  end

  def install
    bin.install "ha", "spar"
    pkgshare.install "tools", "examples", "guides", "contracts", "assets", "README.md", "README.ko.md", "LICENSE"
  end

  test do
    assert_equal "ha #{version}", shell_output("#{bin}/ha --version").strip
    assert_equal "spar #{version}", shell_output("#{bin}/spar --version").strip
    require "json"
    assert_equal "run-rules/3", JSON.parse(shell_output("#{bin}/ha capabilities --format json")).fetch("default_rules")
    assert_predicate pkgshare/"tools/check-result-reference.py", :file?
    assert_predicate pkgshare/"examples/check-result/declaration.json", :file?
  end
end
