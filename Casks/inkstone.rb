cask "inkstone" do
  version "4.9.4"
  sha256 "1b39fa9487b3fd67b8d5ff9b3632d8d039da516e908daf2da424ca1072c0971a"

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
