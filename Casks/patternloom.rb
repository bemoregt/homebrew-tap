cask "patternloom" do
  version "1.0.0"
  sha256 "bb67ea43ae34f8efea7f756b1e8ab7899df4a453575e5ce92ef1f2a29cee6f37"

  url "https://github.com/bemoregt/patternloom/releases/download/v#{version}/PatternLoom.zip"
  name "PatternLoom"
  desc "사진 한 장으로 사방연속무늬(seamless repeat pattern)를 만드는 앱"
  homepage "https://bemoregt.github.io/patternloom/"

  depends_on macos: :sonoma

  app "PatternLoom.app"

  # Personal/ad-hoc-signed app, not notarized -- strip quarantine so Finder
  # doesn't show the Gatekeeper "can't verify developer" block on first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/PatternLoom.app"],
                   sudo: false
  end

  zap trash: "~/Library/Application Support/PatternLoom"
end
