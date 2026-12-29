cask "koda-api" do
  version "0.1.7"
  sha256 "11b4f747acbceaeb134eed1e52f4e54543919429af120c7049bacb578591c2cf"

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
