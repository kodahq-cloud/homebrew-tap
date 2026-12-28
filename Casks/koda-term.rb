cask "koda-term" do
  version "0.1.5"
  sha256 "d2dc76c3a4a75c38e698f63d1b25b121818c545d1599036c8843ef69a5dd9eb1"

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
