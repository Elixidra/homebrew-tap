cask "mnara" do
  version "3.0.9"
  sha256 "b30ee05e77018ab86d77f3f9ecd52d15a7c7c50a7f19c4a99d8c8a3a18ed9412"

  url "https://github.com/Elixidra/Mnara-updates/releases/download/v#{version}/Mnara-#{version}.dmg"
  name "Mnara"
  desc "macOS menu bar system monitor for CPU, GPU, RAM, storage, network, battery, and more"
  homepage "https://elixidra.com/mnara"

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Mnara.app"

  zap trash: [
    "~/Library/Application Support/Mnara",
    "~/Library/Caches/com.Elixidra.lask.Mnara",
    "~/Library/HTTPStorages/com.Elixidra.lask.Mnara",
    "~/Library/Preferences/com.Elixidra.lask.Mnara.plist",
  ]
end
