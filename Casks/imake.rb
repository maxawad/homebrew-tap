cask "imake" do
  version "1.1.15,100363"
  sha256 "51d283e38ea92da2f683f2d249532858bfe6ca81f61112ed2da22dc8b0b0ad65"

  url "https://downloads.imake.lol/releases/#{version.csv.first}.#{version.csv.second}/iMake-macOS.dmg",
      verified: "downloads.imake.lol/"
  name "iMake"
  desc "Agent that turns prompts into apps, sites, and workflows on your own machines"
  homepage "https://imake.lol/"

  livecheck do
    url "https://downloads.imake.lol/releases/latest/macos.json"
    strategy :json do |json|
      "#{json["version"]},#{json["build"]}"
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "iMake.app"

  uninstall quit:      "com.maxawad.imake.mac",
            launchctl: [
              "com.devcluster.cli-server",
              "com.devcluster.quick-tunnel",
            ]

  zap trash: [
    "~/.devcluster",
    "~/Library/Caches/com.maxawad.imake.mac",
    "~/Library/HTTPStorages/com.maxawad.imake.mac",
    "~/Library/LaunchAgents/com.devcluster.cli-server.plist",
    "~/Library/LaunchAgents/com.devcluster.quick-tunnel.plist",
    "~/Library/Logs/iMake",
    "~/Library/Preferences/com.maxawad.imake.mac.plist",
    "~/Library/Saved Application State/com.maxawad.imake.mac.savedState",
  ]
end
