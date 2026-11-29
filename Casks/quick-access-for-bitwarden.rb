cask "quick-access-for-bitwarden" do
  version "0.1.1"
  sha256 "f265a7b3113e9680d73c342256cdc1b5009a4e86a4fa0f9be8700884f5fea180"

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
