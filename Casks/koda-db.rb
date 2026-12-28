cask "koda-db" do
  version "0.1.5"
  sha256 "4e3ff43751ea90266c0a9a2a9f8e3af6fbf888f73961343a46cbdc9bbc84caf8"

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
