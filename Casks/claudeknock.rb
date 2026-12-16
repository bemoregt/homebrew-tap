cask "claudeknock" do
  version "1.0.0"
  sha256 "7bcf8ca8d9b6c75859d7ed41d9d7dce9f2e3308b616a9cdc22cb459a6f708fbd"

  url "https://github.com/bemoregt/claudeknock/releases/download/v#{version}/ClaudeKnock.zip"
  name "ClaudeKnock"
  desc "Claude Code 응답 완료를 트랙패드 진동으로 알려주는 메뉴바 앱"
  homepage "https://bemoregt.github.io/claudeknock/"

  depends_on macos: :ventura

  app "ClaudeKnock.app"

  # Personal/ad-hoc-signed app, not notarized -- strip quarantine so Finder
  # doesn't show the Gatekeeper "can't verify developer" block on first launch.
  postflight do
    system_command "/usr/bin/xattr",
                    args: ["-dr", "com.apple.quarantine", "#{appdir}/ClaudeKnock.app"],
                    sudo: false
  end
end
