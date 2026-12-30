cask "spiralcoloring" do
  version "1.0.0"
  sha256 "9dcaead889df277e4f6a590f2da158e702715adc0c03ff8344da67e97536c6c1"

  url "https://github.com/bemoregt/spiralcoloring/releases/download/v#{version}/SpiralColoring.zip"
  name "SpiralColoring"
  desc "사진으로 나선 색칠 도안을 만드는 앱"
  homepage "https://bemoregt.github.io/spiralcoloring/"

  depends_on macos: :sonoma

  app "SpiralColoring.app"

  # Personal/ad-hoc-signed app, not notarized -- strip quarantine so Finder
  # doesn't show the Gatekeeper "can't verify developer" block on first launch.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/SpiralColoring.app"],
        writable_paths: ["SpiralColoring.app"],
        writable_base:  :appdir
  end

  zap trash: "~/Library/Preferences/com.bemoregt.spiralcoloring.plist"
end
