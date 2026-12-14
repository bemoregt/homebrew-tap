cask "meetradar" do
  version "0.1.0"
  sha256 "73faa6a6109f253612c54d86d7bc9a8862d079d1383b3b6c0255eaedaf62a06a"

  url "https://github.com/bemoregt/meetradar/releases/download/v#{version}/meetRadar.zip"
  name "meetRadar"
  desc "딥러닝 없이 주파수 도메인 신호처리로 회의 화자를 분리하는 macOS 앱"
  homepage "https://bemoregt.github.io/meetradar/"

  depends_on macos: :ventura

  app "meetRadar.app"

  # Personal/ad-hoc-signed app, not notarized -- strip quarantine so Finder
  # doesn't show the Gatekeeper "can't verify developer" block on first launch.
  postflight do
    system_command "/usr/bin/xattr",
                    args: ["-dr", "com.apple.quarantine", "#{appdir}/meetRadar.app"],
                    sudo: false
  end

  zap trash: [
    "~/Library/Application Support/meetRadar",
    "~/Library/Preferences/meetRadar.plist",
  ]
end
