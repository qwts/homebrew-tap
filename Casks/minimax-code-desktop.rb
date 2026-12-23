cask "minimax-code-desktop" do
  arch arm: "-arm64", intel: ""

  version "3.1.29"
  sha256 arm:   "80c1ba010162c851a70cc2a4c6316a3242b152fd541b44e06b25fdadb4c8ddad",
         intel: "05504e800240d42b3813685dec51cdaebdcfdd19256bb4733805ecd3f6faf1f9"

  url "https://file.cdn.minimax.io/public/minimax-agent-prod/release/MiniMax%20Code-#{version}#{arch}.dmg"
  name "MiniMax Code"
  desc "MiniMax Code desktop AI coding environment"
  homepage "https://code.minimax.io/about"

  livecheck do
    url "https://file.cdn.minimax.io/public/minimax-agent-prod/release/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :monterey

  app "MiniMax Code.app"

  uninstall quit: "com.minimax.agent"

  zap trash: [
    "~/Library/Application Support/MiniMax Code",
    "~/Library/Caches/com.minimax.agent",
    "~/Library/Caches/com.minimax.agent.ShipIt",
    "~/Library/Preferences/com.minimax.agent.plist",
    "~/Library/Saved Application State/com.minimax.agent.savedState",
  ]
end
