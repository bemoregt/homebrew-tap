cask "mixmap-0ad" do
  version "0.1.0"
  sha256 "c42dc09467fd7926e81329d7e55faf3863bbb50d6466e6dc1981cf74ecfa1bf8"

  url "https://github.com/bemoregt/mixmap-0ad/releases/download/v#{version}/MixMap0AD.zip"
  name "MixMap for 0 A.D."
  desc "0 A.D. 랜덤맵 두 개를 섞어 새 맵을 만드는 모드"
  homepage "https://bemoregt.github.io/mixmap-0ad/"

  # 0 A.D. 0.28.0 mod folder; the game must be installed separately (https://play0ad.com)
  artifact "mixmap", target: "~/Library/Application Support/0ad/mods/mixmap"
  binary "mixmap-0ad"

  caveats <<~EOS
    0 A.D. 0.28.0이 필요합니다. 설치 후 터미널에서 'mixmap-0ad'로 바로 시작하거나,
    게임의 모드 선택에서 mixmap을 켜세요.
  EOS
end
