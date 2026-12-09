# typed: false
# frozen_string_literal: true

# golem — mobile UI testing framework.
#
# The version / url / sha256 lines below are the release contract: they are
# rewritten in place by `scripts/release.sh --formula Formula/golem.rb` in the
# golem repo each time a release is cut, so this tap never drifts from what was
# actually shipped. The 0.0.0 placeholders below are populated at first release.
class Golem < Formula
  desc "Mobile UI testing framework"
  homepage "https://golem.fail"
  url "https://github.com/golem-fail/golem/releases/download/v0.20.0/golem-0.20.0-aarch64-apple-darwin.tar.gz"
  version "0.20.0"
  sha256 "989cb2123f2354ac7df178e2c30b654d3ec32821d89f5fdce03cc4f942100963"
  license any_of: ["AGPL-3.0-only", "FSL-1.1-ALv2"]

  # Prebuilt binary ships for macOS arm64 only (see the distribution plan).
  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "golem"
    prefix.install "LICENSE", "LICENSES", "THIRD-PARTY-NOTICES.md"
    (prefix/"companions").install "companions/LICENSE"
    (prefix/"docs/licenses").install "docs/licenses/MIT-0.txt"
  end

  def caveats
    <<~EOS
      golem drives real devices, which needs host tooling this formula can't install:
        Android:  adb          →  brew install --cask android-platform-tools
        iOS:      Xcode + sims  →  xcode-select --install  (plus full Xcode from the App Store)

      Verify your environment:
        golem doctor
    EOS
  end

  test do
    assert_match "Mobile UI testing", shell_output("#{bin}/golem --help")
  end
end
