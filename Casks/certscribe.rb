cask "certscribe" do
  version "1.1.1"
  sha256 "7fd1db5e65d7be711e55aedc2db63073c43dbf916f47e16fb4f0a6ad0ebf7f2e"

  url "https://github.com/cloudguyus/CertScribe/releases/download/v#{version}/CertScribe-#{version}.zip"
  name "CertScribe"
  desc "Inspect X.509 certificates without importing them into Keychain"
  homepage "https://github.com/cloudguyus/CertScribe"

  depends_on macos: :sequoia

  app "CertScribe.app"

  zap trash: "~/Library/Preferences/com.cloudguyus.CertScribe.plist"
end
