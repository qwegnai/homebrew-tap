cask "qwegn" do
  version "0.52.1"
  sha256 "1e5ef823fa604f08c1a1f5f655f495f163cbd9e12a017dcbee35f7093c52e803"

  url "https://github.com/qwegnai/qwegn/releases/download/v#{version}/Qwegn-#{version}-macos-arm64.dmg"
  name "Qwegn"
  desc "Native Apple Silicon LLM, VLM, and System-1 inference engine"
  homepage "https://qwegn.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Qwegn.app"
  binary "#{appdir}/Qwegn.app/Contents/MacOS/qwg"

  uninstall quit: "ai.qwegn.menu"

  zap trash: [
    "~/Library/Application Support/Qwegn",
    "~/Library/Preferences/ai.qwegn.menu.plist",
  ]
end
