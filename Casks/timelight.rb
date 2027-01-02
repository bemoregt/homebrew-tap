cask "timelight" do
  version "1.0.0"
  sha256 "f8f6cd37ed850fb92ad2684f60cee671716c7348fd0e7136f7c33a2d251c5899"

  url "https://github.com/bemoregt/timelight/releases/download/v#{version}/TimeLight.zip"
  name "TimeLight"
  desc "빛이 닿은 사람만 시간이 흐르는 영상 앱"
  homepage "https://bemoregt.github.io/timelight/"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "TimeLight.app"

  # Personal/ad-hoc-signed app, not notarized -- strip quarantine so Finder
  # doesn't show the Gatekeeper "can't verify developer" block on first launch.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/TimeLight.app"],
        writable_paths: ["TimeLight.app"],
        writable_base:  :appdir
  end

  zap trash: [
    "~/Library/Preferences/com.bemoregt.timelight.plist",
  ]
end
