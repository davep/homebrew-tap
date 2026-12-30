cask "guides" do
  version "0.1.0"
  sha256 "fe8422ec54cbfe001f4c31c2bb05b7ed1b9fc307d7683be8a953a8a3e9588685"

  url "https://github.com/davep/guides/releases/download/v0.1.0/Guides-#{version}-macos-universal.dmg"
  name "Guides"
  desc "Cross-platform GUI Norton Guide reader"
  homepage "https://github.com/davep/guides"

  app "Guides.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Guides.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/org.davep.guides",
    "~/Library/Caches/org.davep.guides",
  ]
end
