cask "koda-term" do
  version "0.1.0"
  sha256 "8e799114273cf3d410748525dbb6fd59e29364537c2222bcf09f80e31a3fee67"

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
