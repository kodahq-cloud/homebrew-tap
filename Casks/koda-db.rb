cask "koda-db" do
  version "0.1.9"
  sha256 "28fb18afc3cde7394f5e9dc0adb6fbf0e77afee71c3ecae96e2d8c24bd7dfea4"

  url "https://download.kodahq.cloud/db/v#{version}/koda-db-#{version}-macos.dmg"
  name "Koda DB"
  desc "Lightweight native unified database studio for macOS"
  homepage "https://kodahq.cloud/koda-db"

  app "koda-db.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/koda-db.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/koda-db",
    "~/Library/Caches/cloud.kodahq.db",
    "~/Library/Preferences/cloud.kodahq.db.plist",
  ]
end
