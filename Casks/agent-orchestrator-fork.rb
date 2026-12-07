cask "agent-orchestrator-fork" do
  arch arm: "arm64", intel: "x64"

  version "0.15.3-fork.2"
  sha256 arm:   "e092fb18d23835f97dc32f70f1e42f578f21c21d767222e79974295c1df46648",
         intel: "f76024ecfb6fc264e2bb735320c35d4d6fe84809b4e8111738fe029a7a8cfed9"

  url "https://github.com/AronPerez/agent-orchestrator/releases/download/v#{version}/Orchestrator-darwin-#{arch}-#{version}.zip"
  name "Agent Orchestrator"
  desc "Fork build of the supervisor for coding agents running in parallel"
  homepage "https://github.com/AronPerez/agent-orchestrator"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+-fork\.\d+)$/i)
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: "agent-orchestrator"
  depends_on macos: :ventura

  app "Agent Orchestrator.app"
  binary "#{appdir}/Agent Orchestrator.app/Contents/Resources/daemon/ao"

  uninstall quit: "dev.agent-orchestrator.desktop"

  zap trash: [
    "~/Library/Caches/agent-orchestrator-updater",
    "~/Library/Preferences/dev.agent-orchestrator.desktop.plist",
    "~/Library/Saved Application State/dev.agent-orchestrator.desktop.savedState",
  ]
end
