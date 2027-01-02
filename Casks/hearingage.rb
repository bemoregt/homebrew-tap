cask "hearingage" do
  version "1.0.0"
  sha256 "974b0e3154b39bd7aade18fe20a4c64bd2880ea77ea410584a9e7f7af821e0fa"

  url "https://github.com/bemoregt/hearingage/releases/download/v#{version}/HearingAge.zip"
  name "HearingAge"
  desc "어디까지 들리는지로 청각 나이를 알려 주는 앱"
  homepage "https://bemoregt.github.io/hearingage/"

  depends_on macos: :sonoma

  app "HearingAge.app"

  # Personal/ad-hoc-signed app, not notarized -- strip quarantine so Finder
  # doesn't show the Gatekeeper "can't verify developer" block on first launch.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/HearingAge.app"],
        writable_paths: ["HearingAge.app"],
        writable_base:  :appdir
  end

  zap trash: "~/Library/Preferences/com.bemoregt.hearingage.plist"
end
