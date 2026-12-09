cask "artmask" do
  version "1.0.0"
  sha256 "4fe0ee40e66883432e46ebb5b408c1d211dd15f3422b485669aa192fd751026c"

  url "https://github.com/bemoregt/artmask/releases/download/v#{version}/ArtMask.zip"
  name "ArtMask"
  desc "명화 속 입·눈·코를 카메라 얼굴로 실시간 자동 합성하는 앱"
  homepage "https://bemoregt.github.io/artmask/"

  depends_on macos: :ventura

  app "ArtMask.app"

  # Personal/ad-hoc-signed app, not notarized -- strip quarantine so Finder
  # doesn't show the Gatekeeper "can't verify developer" block on first launch.
  postflight do
    system_command "/usr/bin/xattr",
                    args: ["-dr", "com.apple.quarantine", "#{appdir}/ArtMask.app"],
                    sudo: false
  end
end
