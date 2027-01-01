cask "inkstone" do
  version "4.9.6"
  sha256 "618be5b3d7cf8c59ec656895259bf774fec5e4dc519723c215c56ef81fd382c2"

  url "https://github.com/raistlinsha-plus/inkstone/releases/download/v#{version}/Inkstone-v#{version}-macos-arm64-notarized.dmg"
  name "Inkstone"
  name "砚台"
  desc "Local Markdown notes, EPUB reading and AI answers with citations"
  homepage "https://github.com/raistlinsha-plus/inkstone"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Inkstone.app"
end
