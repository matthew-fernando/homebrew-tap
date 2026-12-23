cask "fermata" do
  version "1.0.1"
  sha256 "43b699e3237206862bbd4328bcec2ded7eb05c6307cf725997cc53604e481942"

  url "https://github.com/matthew-fernando/Fermata/releases/download/v#{version}/Fermata_#{version}_universal.dmg"
  name "Fermata"
  desc "Menu bar break timer that earns break time as you work"
  homepage "https://github.com/matthew-fernando/Fermata"

  auto_updates true

  app "Fermata.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Fermata.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.matthewfernando.fermata",
    "~/Library/Caches/com.matthewfernando.fermata",
    "~/Library/WebKit/com.matthewfernando.fermata",
  ]
end