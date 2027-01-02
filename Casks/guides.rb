cask "guides" do
  version "0.3.0"
  sha256 "e0b207b1ac9c60171ebdbc96f7ec72ec1f9deb0c695d9ea141d3842eac543949"

  url "https://github.com/davep/guides/releases/download/v0.3.0/Guides-#{version}-macos-universal.dmg"
  name "Guides"
  desc "Cross-platform GUI Norton Guide reader"
  homepage "https://github.com/davep/guides"

  app "Guides.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Guides.app"]
  end

  uninstall quit: "org.davep.guides"

  zap trash: [
    "~/Library/Application Support/org.davep.guides",
    "~/Library/Caches/org.davep.guides",
  ]
end
