class Jaekit < Formula
  desc "Seal Core (ha) and Spar (spar): recorded completion for coding-agent goals"
  homepage "https://github.com/jgoneit/jaekit"
  version "0.1.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jgoneit/jaekit/releases/download/v0.1.8/ha_0.1.8_darwin_arm64.tar.gz"
      sha256 "c91a69356a0a307703da430c93a06f2f223b057871154cfbfc4574e4537b157f"
    end
    on_intel do
      url "https://github.com/jgoneit/jaekit/releases/download/v0.1.8/ha_0.1.8_darwin_amd64.tar.gz"
      sha256 "75b6b9736780db7a56d50dd0818a7381b1b5ef4dfc00a92adbe0d31cb8ab7a37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jgoneit/jaekit/releases/download/v0.1.8/ha_0.1.8_linux_arm64.tar.gz"
      sha256 "23faf5d2f2591902cbfe06cf3c7e11581d3bc1adb668ce3075087acfa488119c"
    end
    on_intel do
      url "https://github.com/jgoneit/jaekit/releases/download/v0.1.8/ha_0.1.8_linux_amd64.tar.gz"
      sha256 "d55a1e46d0f6fe45dbd42f69ee4dfe28edb684a3428b4d9afef901ee553ba2dd"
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
