cask "agent-empire" do
  version "0.5.1"
  sha256 "64a5e19eb832d53cbf3b0a6e8c6e1a833298f129324656995a2fab411c48b1ae"

  url "https://github.com/AndrewBoryk/agent-empire-releases/releases/download/mac-v#{version}/AgentEmpire.dmg",
      verified: "github.com/AndrewBoryk/agent-empire-releases/"
  name "Agent Empire"
  desc "Menu bar app for Claude Code and Codex usage, limits and a live project map"
  homepage "https://agentempire.codes/"

  livecheck do
    url "https://agentempire.codes/download/mac/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Agent Empire.app"

  uninstall quit: "codes.agentempire.desktop"

  # ~/.agent-empire is left alone: it holds the usage history the collector keeps.
  zap trash: [
    "~/Library/Caches/codes.agentempire.desktop",
    "~/Library/HTTPStorages/codes.agentempire.desktop",
    "~/Library/Logs/Agent Empire",
    "~/Library/Preferences/codes.agentempire.desktop.plist",
    "~/Library/WebKit/codes.agentempire.desktop",
  ]

  caveats <<~EOS
    Open Agent Empire from Applications. It lives in your menu bar.
    To see your usage, set up this Mac at https://agentempire.codes
  EOS
end
