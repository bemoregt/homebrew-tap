cask "drowsyguard" do
  version "1.1.0"
  sha256 "8a35fe358fe936c86b7c7eab0f28adca1c92fcfc007254637d8ca05c9e181e4d"

  url "https://github.com/bemoregt/drowsyguard/releases/download/v#{version}/DrowsyGuard.zip"
  name "DrowsyGuard"
  desc "카메라로 졸음을 감지해서 트랙패드 진동(또는 알림음)으로 깨워주는 앱"
  homepage "https://bemoregt.github.io/drowsyguard/"

  depends_on macos: :ventura

  app "DrowsyGuard.app"

  # Personal/ad-hoc-signed app, not notarized -- strip quarantine so Finder
  # doesn't show the Gatekeeper "can't verify developer" block on first launch.
  postflight do
    system_command "/usr/bin/xattr",
                    args: ["-dr", "com.apple.quarantine", "#{appdir}/DrowsyGuard.app"],
                    sudo: false
  end
end
