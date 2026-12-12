cask "macserv" do
  version "1.0.0-beta.4"
  sha256 "254f05b38314d2a8b521df0a221ca984208dc466a5b26d046510f2a8f442c563"

  url "https://github.com/MacOServe/macserv/releases/download/v#{version}/MacServ-#{version}.dmg"
  name "MacServ"
  desc "Websites, web apps and file sharing for a home or office server"
  homepage "https://macoserve.github.io/"

  # Includes pre-releases (betas), which the standard GitHub check skips.
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[\w.]+)?)$/i)
    strategy :github_releases do |json, regex|
      json.filter_map do |release|
        next if release["draft"]

        release["tag_name"]&.[](regex, 1)
      end
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "MacServ.app"

  uninstall launchctl: "com.macserv.helper",
            quit:      "com.macserv.MacServ"

  # Only MacServ's own settings, caches and logs: never the websites, databases or apps it set up.
  zap trash: [
    "/Library/Logs/MacServ",
    "~/Library/Caches/com.macserv.MacServ",
    "~/Library/HTTPStorages/com.macserv.MacServ",
    "~/Library/Preferences/com.macserv.MacServ.plist",
    "~/Library/Saved Application State/com.macserv.MacServ.savedState",
  ]

  caveats <<~EOS
    MacServ is in public beta.

    When MacServ asks, allow its helper in System Settings › General › Login Items & Extensions.
  EOS
end
