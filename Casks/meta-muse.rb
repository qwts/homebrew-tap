require_relative "../lib/meta_muse_download_strategy"

cask "meta-muse" do
  version :latest
  sha256 :no_check

  url "https://ai.meta.com/muse/download/",
      using: MetaMuseDownloadStrategy
  name "Muse"
  desc "Meta personal AI assistant for managing tasks, files, and projects"
  homepage "https://ai.meta.com/muse/"

  auto_updates true
  conflicts_with cask: "muse"
  depends_on macos: :sequoia

  app "Muse.app"

  uninstall quit: "com.meta.endo"

  zap trash: [
    "~/Library/Application Support/com.meta.endo",
    "~/Library/Caches/com.meta.endo",
    "~/Library/HTTPStorages/com.meta.endo",
    "~/Library/Preferences/com.meta.endo.plist",
    "~/Library/WebKit/com.meta.endo",
  ]
end
