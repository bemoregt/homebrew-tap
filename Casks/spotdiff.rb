cask "spotdiff" do
  version "1.0.0"
  sha256 "da562ff29cea0c25c238d53a94bb5b2d8a4c50651509fbdf87442ab8c74deb4d"

  url "https://github.com/bemoregt/spotdiff/releases/download/v#{version}/SpotDiff.zip"
  name "SpotDiff"
  desc "사진 한 장으로 틀린그림찾기 퍼즐을 만드는 앱"
  homepage "https://bemoregt.github.io/spotdiff/"

  depends_on macos: :sonoma

  app "SpotDiff.app"

  # Personal/ad-hoc-signed app, not notarized -- strip quarantine so Finder
  # doesn't show the Gatekeeper "can't verify developer" block on first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/SpotDiff.app"],
                   sudo: false
  end

  zap trash: "~/Library/Containers/com.bemoregt.spotdiff"
end
