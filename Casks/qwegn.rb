cask "qwegn" do
  version "0.56.0"
  sha256 "bbcff4fde247bdded00268ecef0906fae64421c2c324227ab63ef5cb06fe2800"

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
  binary "#{appdir}/Qwegn.app/Contents/MacOS/qwg-agent"

  uninstall quit: "ai.qwegn.menu"

  zap trash: [
    "~/Library/Application Support/Qwegn",
    "~/Library/Preferences/ai.qwegn.menu.plist",
  ]
end
