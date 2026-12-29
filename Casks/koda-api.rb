cask "koda-api" do
  version "0.1.9"
  sha256 "39e0568bc3854846379fc3629bda12f699c04687e6aaf33a2300b80e79950d1c"

  url "https://download.kodahq.cloud/desktop/v#{version}/koda-api-#{version}-macos.dmg"
  name "Koda API"
  desc "Lightweight native desktop suite for API development, mocking, and testing"
  homepage "https://kodahq.cloud/koda-api"

  app "koda-api.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/koda-api.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/koda-api",
    "~/Library/Caches/cloud.kodahq.api",
    "~/Library/Preferences/cloud.kodahq.api.plist",
  ]
end
