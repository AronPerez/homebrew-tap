cask "agent-orchestrator-fork" do
  arch arm: "arm64", intel: "x64"

  version "0.15.10-fork.1"
  sha256 arm:   "cd086a720c319d84e69ba5ed8ae47dbd89a19351e39ea9d8c70e444842facfcc",
         intel: "73d41d3977145e21407b558daa3917e585ef6bb40598334850bfd7955687ea87"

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
