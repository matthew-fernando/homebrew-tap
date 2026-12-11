cask "fermata" do
  version "0.5.1"
  sha256 "d0a27ea7276c0c217f9a6911314ac1e6ab525333e43f608f4f465e26090aae13"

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