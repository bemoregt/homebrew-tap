cask "noisefall" do
  version "1.0.0"
  sha256 "675a6882b323381e9405f5d457a767da239980c7de86f5f1a9ffd8d9058d3ed3"

  url "https://github.com/bemoregt/noisefall/releases/download/v#{version}/NoiseFall.zip"
  name "NoiseFall"
  desc "주변 소음을 waterfall 그래프로 보여주는 측정 앱"
  homepage "https://bemoregt.github.io/noisefall/"

  depends_on macos: :sonoma

  app "NoiseFall.app"

  # Personal/ad-hoc-signed app, not notarized -- strip quarantine so Finder
  # doesn't show the Gatekeeper "can't verify developer" block on first launch.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/NoiseFall.app"],
        writable_paths: ["NoiseFall.app"],
        writable_base:  :appdir
  end

  zap trash: "~/Library/Preferences/com.bemoregt.noisefall.plist"
end
