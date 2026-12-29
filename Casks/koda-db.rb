cask "koda-db" do
  version "0.1.7"
  sha256 "c187312388f2dbf4216ee6bfb28a1d388594f50c82e2f87d0bbc1f577eae27a1"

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
