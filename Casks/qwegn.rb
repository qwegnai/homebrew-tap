cask "qwegn" do
  version "0.53.0"
  sha256 "6062f189cd0f8081b69ce4366d38aa443d578a6554c5b3024141cc09fa1819d4"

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
