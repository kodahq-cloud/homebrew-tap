cask "koda-api" do
  version "0.1.6"
  sha256 "15f0d49d35f0e50c0baee248cda78b3b44fa0a7654fa2ed3744bb9ca9d6ebd5f"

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
