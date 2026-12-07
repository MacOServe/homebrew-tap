# MacOServe Homebrew tap

Installs [MacServ](https://github.com/MacOServe/macserv) with [Homebrew](https://brew.sh):

```sh
brew tap macoserve/tap
brew trust macoserve/tap
brew install --cask macserv
```

(Homebrew asks you to trust a tap before it loads anything from it that isn't Homebrew's own.)

Update it with `brew upgrade --cask macserv`, and remove it with `brew uninstall --cask macserv`.
Removing MacServ leaves the websites, databases and apps it set up alone; `brew uninstall --zap`
also removes MacServ's own settings, caches and logs, but still not those.

MacServ is in public beta and isn't notarised by Apple yet, so the first time you open it, click
**Done**, then **Open Anyway** in **System Settings › Privacy & Security**.

## Releasing a new version

Update `version` and `sha256` in [Casks/macserv.rb](Casks/macserv.rb) to the new release's: the
version is the whole tag without its `v` (`0.9.0-beta.3` for `v0.9.0-beta.3`), and the checksum is
`shasum -a 256 MacServ-<version>.dmg`. The URL and the livecheck block follow the version.

Then check it:

```sh
brew style Casks/macserv.rb
brew audit --cask --online macoserve/tap/macserv
brew livecheck --cask macoserve/tap/macserv
```

While it's a beta, `brew audit` reports that the release is a GitHub pre-release; that only matters
to Homebrew's own cask list, not to this tap.
