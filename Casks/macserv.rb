cask "macserv" do
  version "0.9.0,beta.2"
  sha256 "f7e19c498f33666609ae52f3ff34e210245476a9bca4c105953bdd626bddfdb2"

  url "https://github.com/MacOServe/macserv/releases/download/v#{version.csv.first}-#{version.csv.second}/MacServ-#{version.csv.first}-#{version.csv.second}.dmg"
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

        release["tag_name"]&.[](regex, 1)&.sub("-", ",")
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
    MacServ is in public beta and isn't notarised by Apple yet. The first time you open it,
    macOS says it can't check it: click Done, then open System Settings › Privacy & Security
    and click Open Anyway next to the message about MacServ.

    When MacServ asks, allow its helper in System Settings › General › Login Items & Extensions.
  EOS
end
