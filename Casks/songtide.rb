cask "songtide" do
  version "1.2.2"
  sha256 "32fa549d2b32234b536416d8532060d8b18c8a4a9a53a1ee311c29782a2611b3"

  url "https://songtide.dcoded.dev/releases/Songtide-#{version}.dmg"
  name "Songtide"
  desc "Native YouTube Music app with an equalizer, visualizer and lyrics"
  homepage "https://songtide.dcoded.dev/"

  livecheck do
    url "https://songtide.dcoded.dev/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Songtide.app"

  zap trash: [
    "~/Library/Containers/dev.dcoded.songtide",
    "~/Library/Containers/dev.dcoded.songtide.widget",
    "~/Library/Group Containers/YQ9V6SFRL4.dev.dcoded.songtide",
  ]
end
