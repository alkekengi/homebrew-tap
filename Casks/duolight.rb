cask "duolight" do
  version "0.1.2"
  sha256 "16528070a6063267c6c6085def311cab87be0887091e7d345c6c56da3300c651"

  url "https://github.com/alkekengi/duolight/releases/download/v#{version}/DuoLight-#{version}.zip"
  name "DuoLight"
  desc "Switch a single app between light and dark"
  homepage "https://github.com/alkekengi/duolight"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "DuoLight.app"

  uninstall quit: "local.duolight.app"

  zap trash: "~/Library/Preferences/local.duolight.app.plist"

  caveats <<~EOS
    DuoLight is not notarized by Apple, so macOS blocks it the first time.
    Open it once, then choose Open Anyway in:
      System Settings > Privacy & Security

    Then turn it on in:
      System Settings > Privacy & Security > Accessibility
    macOS asks for this again after every update. If DuoLight is already in
    the list, remove it with the minus button first.
  EOS
end
