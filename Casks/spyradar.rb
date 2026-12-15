cask "spyradar" do
  version "1.0.0"
  sha256 "ba0189f589b99195a817004ae8c020bb1ab0166f49ea36f961388af8a77bbb3a"

  url "https://github.com/bemoregt/spyradar/releases/download/v#{version}/SpyRadar.zip"
  name "SpyRadar"
  desc "몰카 렌즈와 투과형 거울을 가벼운 신호처리로 찾아주는 완전 오프라인 macOS 앱"
  homepage "https://bemoregt.github.io/spyradar/"

  depends_on macos: :ventura

  app "SpyRadar.app"

  # Personal/ad-hoc-signed app, not notarized -- strip quarantine so Finder
  # doesn't show the Gatekeeper "can't verify developer" block on first launch.
  postflight do
    system_command "/usr/bin/xattr",
                    args: ["-dr", "com.apple.quarantine", "#{appdir}/SpyRadar.app"],
                    sudo: false
  end
end
