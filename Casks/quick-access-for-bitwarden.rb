cask "quick-access-for-bitwarden" do
  version "0.2.1"
  sha256 "461b1f6084f69c8d7f683de921346e3160d2605c172a824de00d4c512fdb6ec9"

  url "https://github.com/lifo9/quick-access-for-bitwarden/releases/download/v#{version}/Quick-Access-for-Bitwarden-#{version}.dmg"
  name "Quick Access for Bitwarden"
  desc "Spotlight-style panel to search the Bitwarden vault and copy values"
  homepage "https://github.com/lifo9/quick-access-for-bitwarden"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Quick Access for Bitwarden.app"

  uninstall quit: "dev.filo.quick-access-for-bitwarden"

  zap trash: "~/Library/Preferences/dev.filo.quick-access-for-bitwarden.plist"

  caveats <<~EOS
    #{token} is a companion to the Bitwarden desktop app, which has to be
    running and logged in, with "Unlock with Touch ID" switched on in its settings.
  EOS
end
