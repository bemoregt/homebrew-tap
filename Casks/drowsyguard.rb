cask "drowsyguard" do
  version "1.1.1"
  sha256 "0b980b032f3286eb6f26baf41c589faee080ab68c016375c7f37495d0dbb7edd"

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
