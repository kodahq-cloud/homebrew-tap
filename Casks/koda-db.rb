cask "koda-db" do
  version "0.1.4"
  sha256 "32bdfe657f11d003a38429fba5e2fcc94fa080c96973c8d2ee81be1057a8b7b0"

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
