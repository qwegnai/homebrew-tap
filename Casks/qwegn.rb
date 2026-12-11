cask "qwegn" do
  version "0.52.0"
  sha256 "63238a3ba9b61393cbbc41709e0044d73a4be1f61a326b0261ca9b9572385333"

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
