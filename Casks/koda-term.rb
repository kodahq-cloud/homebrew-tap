cask "koda-term" do
  version "0.1.6"
  sha256 "984e7de274857e6a28bd238ee9f136681060d2c30a12b8d70d1381c718a4f08f"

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
