cask "macserv" do
  version "1.0.0-beta.1"
  sha256 "739ba096be5d6a26800d081e59bd49e157586487c3f2a4eca85ee196ba2127aa"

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
