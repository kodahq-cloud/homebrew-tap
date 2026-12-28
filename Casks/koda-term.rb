cask "koda-term" do
  version "0.1.6"
  sha256 "a91f9673bf0b72f20b56bf34cc7f7dcfe8081732ddb9a7b0cf266ade9d12563a"

  url "https://download.kodahq.cloud/term/v#{version}/koda-term-#{version}-macos.dmg"
  name "Koda Term"
  desc "Lightweight native SSH terminal and SFTP client for macOS"
  homepage "https://kodahq.cloud/koda-term"

  app "koda-term.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/koda-term.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/cloud.kodahq.term",
    "~/Library/Caches/cloud.kodahq.term",
    "~/Library/Preferences/cloud.kodahq.term.plist",
  ]
end
