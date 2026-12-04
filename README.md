# MacOServe Homebrew tap

Installs [MacServ](https://github.com/MacOServe/macserv) with [Homebrew](https://brew.sh):

```sh
brew install --cask macoserve/tap/macserv
```

Update it with `brew upgrade --cask macserv`, and remove it with `brew uninstall --cask macserv`.
Removing MacServ leaves the websites, databases and apps it set up alone; `brew uninstall --zap`
also removes MacServ's own settings, caches and logs, but still not those.

MacServ is in public beta and isn't notarised by Apple yet, so the first time you open it, click
**Done**, then **Open Anyway** in **System Settings › Privacy & Security**.

## Releasing a new version

Update `version` and `sha256` in [Casks/macserv.rb](Casks/macserv.rb) to the new release's
(`shasum -a 256 MacServ-X.Y.Z.dmg`), then check it:

```sh
brew style Casks/macserv.rb
brew audit --cask --online macoserve/tap/macserv
```
