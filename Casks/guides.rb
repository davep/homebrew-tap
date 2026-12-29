cask "guides" do
  version "0.0.1"
  sha256 "727d9980937b83118654b2423ea8e811f2d07091a4af45e88d8ff3c63bb46e35"

  url "https://github.com/davep/guides/releases/download/v0.0.1/Guides-#{version}-macos-universal.dmg"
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
