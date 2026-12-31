cask "guides" do
  version "0.2.0"
  sha256 "d7057b6243441f299d6e9b521c1647dfed07ad3bb72c1b8ac62c6be74d33a21f"

  url "https://github.com/davep/guides/releases/download/v0.2.0/Guides-#{version}-macos-universal.dmg"
  name "Guides"
  desc "Cross-platform GUI Norton Guide reader"
  homepage "https://github.com/davep/guides"

  app "Guides.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Guides.app"],
                   sudo: false

    lsregister = "/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister"
    if File.executable?(lsregister)
      system_command lsregister,
                     args: ["-f", "#{appdir}/Guides.app"],
                     sudo: false,
                     must_succeed: false
    end
  end

  zap trash: [
    "~/Library/Application Support/org.davep.guides",
    "~/Library/Caches/org.davep.guides",
  ]
end
