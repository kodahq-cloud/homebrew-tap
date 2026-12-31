cask "koda-api" do
  version "0.1.11"
  sha256 "bd71de053df3839fa4d4d99c6f386c04dffdb5b180474cf66978a984b7c1f587"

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
