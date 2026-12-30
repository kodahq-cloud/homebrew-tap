cask "koda-term" do
  version "0.1.10"
  sha256 "41eaa7ad520b1efe4551b40bd2e7eb753754e2772c6cb421f1031ef9e6b412d4"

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
