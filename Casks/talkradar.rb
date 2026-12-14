cask "talkradar" do
  version "0.1.0"
  sha256 :no_check # TODO: 첫 릴리즈(TalkRadar.zip) 업로드 후 실제 sha256으로 교체하고 no_check 제거

  url "https://github.com/bemoregt/talkradar/releases/download/v#{version}/TalkRadar.zip"
  name "TalkRadar"
  desc "회의 녹음에서 화자별 발언 패턴(빈도·시간·음량·피치·속도)을 찾아주는 macOS 앱"
  homepage "https://bemoregt.github.io/talkradar/"

  depends_on macos: :ventura

  app "TalkRadar.app"

  # Personal/ad-hoc-signed app, not notarized -- strip quarantine so Finder
  # doesn't show the Gatekeeper "can't verify developer" block on first launch.
  postflight do
    system_command "/usr/bin/xattr",
                    args: ["-dr", "com.apple.quarantine", "#{appdir}/TalkRadar.app"],
                    sudo: false
  end

  zap trash: [
    "~/Library/Application Support/TalkRadar",
    "~/Library/Preferences/com.bemoregt.talkradar.plist",
  ]
end
