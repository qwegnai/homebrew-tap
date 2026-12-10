cask "qwegn" do
  version "0.51.1"
  sha256 "ef506c849a41a3eaa8e692abe240eb2bb8df228b785e659c42fd585f44d73604"

  url "https://github.com/qwegnai/qwegn/releases/download/v#{version}/Qwegn-#{version}-macos-arm64.dmg",
      verified: "github.com/qwegnai/qwegn/"
  name "Qwegn"
  desc "Native Apple Silicon LLM, VLM, and System-1 inference engine"
  homepage "https://qwegn.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Qwegn.app"
  binary "#{appdir}/Qwegn.app/Contents/MacOS/qwg"

  uninstall quit: "ai.qwegn.menu"

  zap trash: [
    "~/Library/Application Support/Qwegn",
    "~/Library/Preferences/ai.qwegn.menu.plist",
  ]
end
