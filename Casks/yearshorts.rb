cask "yearshorts" do
  version "1.0.0"
  sha256 "41ac1e59100d00860089b2890e911c4660679841ba51d8fdb32a655bc31c30d6"

  url "https://github.com/bemoregt/yearshorts/releases/download/v#{version}/YearShorts.zip"
  name "YearShorts"
  desc "연도를 고르면 그 시절 쇼츠를 이어서 보여 주는 앱"
  homepage "https://bemoregt.github.io/yearshorts/"

  depends_on macos: :sonoma

  app "YearShorts.app"

  # Personal/ad-hoc-signed app, not notarized -- strip quarantine so Finder
  # doesn't show the Gatekeeper "can't verify developer" block on first launch.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/YearShorts.app"],
        writable_paths: ["YearShorts.app"],
        writable_base:  :appdir
  end

  zap trash: [
    "~/Library/Caches/com.bemoregt.yearshorts",
    "~/Library/Preferences/com.bemoregt.yearshorts.plist",
    "~/Library/WebKit/com.bemoregt.yearshorts",
  ]
end
