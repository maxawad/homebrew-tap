cask "imake" do
  version "1.1.16,100373"
  sha256 "7237d7810862d1f054230d81873e77b9aa94f5808423f9d667bd90d11e8cb7b3"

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
