cask "todoradar" do
  version "1.0.0"
  sha256 "9407dbde61cbab7226b099f3d657c9e81138a26c624eb1e674fe66042d82744e"

  url "https://github.com/bemoregt/todoradar/releases/download/v#{version}/TodoRadar.zip"
  name "TodoRadar"
  desc "선호도·긴급성·난이도를 거미집 차트로 채점해 할일 우선순위를 정하는 앱"
  homepage "https://bemoregt.github.io/todoradar/"

  depends_on macos: :sonoma

  app "TodoRadar.app"

  # Personal/ad-hoc-signed app, not notarized -- strip quarantine so Finder
  # doesn't show the Gatekeeper "can't verify developer" block on first launch.
  postflight do
    system_command "/usr/bin/xattr",
                    args: ["-dr", "com.apple.quarantine", "#{appdir}/TodoRadar.app"],
                    sudo: false
  end

  zap trash: [
    "~/Library/Application Support/TodoRadar",
  ]
end
