cask "koda-db" do
  version "0.1.6"
  sha256 "cbd76fa4e03548074d596ab0a10cd697ada3e49e3bbaae22ccfb8b7888f3b228"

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
