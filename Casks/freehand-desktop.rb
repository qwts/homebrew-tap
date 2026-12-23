cask "freehand-desktop" do
  arch arm: "-arm64", intel: ""

  version "0.1.6"
  sha256 arm:   "56b8e1556ac9788c6f048174b37074d14b39d7a23a73c57c5da148a53e769feb",
         intel: "346589cebd36c09ed3318e8ccd9f59d98897c380c39414e3c464ec5467cdd317"

  url "https://github.com/microsoft/FreeHand/releases/download/v#{version}/Freehand-#{version}#{arch}.dmg"
  name "Freehand"
  desc "Local-first AI agent workbench with a bundled Freehand CLI"
  homepage "https://github.com/microsoft/FreeHand"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases do |json, regex|
      json.filter_map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  depends_on :macos

  app "Freehand.app"

  zap trash: [
    "~/Library/Application Support/Freehand",
    "~/Library/Application Support/freehand-desktop",
    "~/Library/Caches/com.microsoft.freehand",
    "~/Library/Caches/com.microsoft.freehand.ShipIt",
    "~/Library/Preferences/com.microsoft.freehand.plist",
    "~/Library/Saved Application State/com.microsoft.freehand.savedState",
  ]

  caveats <<~EOS
    Preview builds of Freehand Desktop are currently ad-hoc signed and not notarized.
    If macOS Gatekeeper blocks the app on first launch, install with `--no-quarantine`
    or clear the quarantine attribute once:

      xattr -cr /Applications/Freehand.app
  EOS
end
