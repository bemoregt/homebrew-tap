cask "snoring-detector" do
  version "1.0.0"
  sha256 "0f45e646d4b08347b51cf9440aa7c283cbcdc1e588aeeabe5a624cd359fc4c5a"

  url "https://github.com/bemoregt/snoring-detector/releases/download/v#{version}/SnoringDetector.zip"
  name "Sleep Snoring Detector"
  desc "기준선 스펙트로그램과 비교해 코골이 구간만 자동으로 녹음하는 수면 녹음 앱"
  homepage "https://bemoregt.github.io/snoring-detector/"

  depends_on macos: :sonoma

  app "SnoringDetector.app"

  # Personal/ad-hoc-signed app, not notarized -- strip quarantine so Finder
  # doesn't show the Gatekeeper "can't verify developer" block on first launch.
  postflight do
    system_command "/usr/bin/xattr",
                    args: ["-dr", "com.apple.quarantine", "#{appdir}/SnoringDetector.app"],
                    sudo: false
  end

  zap trash: [
    "~/Library/Application Support/SnoringDetector",
  ]
end
