cask "koda-api" do
  version "0.1.3"
  sha256 "b26d8b2bba2c0fd0b164ac6ea9e42428e9f52462f1c06b743e3c502b5d6a16e5"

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
