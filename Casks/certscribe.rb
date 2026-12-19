cask "certscribe" do
  version "1.2.0"
  sha256 "e694702a696b67672ca512a72a651a7cdf9b447d8bf7efe6f7f2ef69e5323a9c"

  url "https://github.com/cloudguyus/CertScribe/releases/download/v#{version}/CertScribe-#{version}.zip"
  name "CertScribe"
  desc "Inspect X.509 certificates without importing them into Keychain"
  homepage "https://github.com/cloudguyus/CertScribe"

  depends_on macos: :sequoia

  app "CertScribe.app"

  zap trash: "~/Library/Preferences/com.cloudguyus.CertScribe.plist"
end
