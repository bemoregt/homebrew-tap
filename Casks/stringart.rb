cask "stringart" do
  version "1.0.0"
  sha256 "8d1aa81e0b264e583072f523a8177e6dbeb757fe2adea3492b6a8ae350bfae8b"

  url "https://github.com/bemoregt/stringart/releases/download/v#{version}/StringArt.zip"
  name "StringArt"
  desc "사진을 실 한 가닥 그림으로 만드는 앱"
  homepage "https://bemoregt.github.io/stringart/"

  depends_on macos: :sonoma

  app "StringArt.app"

  # Personal/ad-hoc-signed app, not notarized -- strip quarantine so Finder
  # doesn't show the Gatekeeper "can't verify developer" block on first launch.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/StringArt.app"],
        writable_paths: ["StringArt.app"],
        writable_base:  :appdir
  end

  zap trash: "~/Library/Preferences/com.bemoregt.stringart.plist"
end
