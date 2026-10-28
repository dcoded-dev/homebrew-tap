cask "songtide" do
  version "1.2.1"
  sha256 "85820af5b48365be9b2d58a4ccb073a4269447e42343b2c6354d1e427897fc67"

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
