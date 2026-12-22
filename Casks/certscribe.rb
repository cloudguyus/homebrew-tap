cask "certscribe" do
  version "2.0.0"
  sha256 "1ddb8274a2f39c7c9fc86f62c351b20c2dcf9b12c71ef63470234f21a5edf7ad"

  url "https://github.com/cloudguyus/CertScribe/releases/download/v#{version}/CertScribe-#{version}.zip"
  name "CertScribe"
  desc "Inspect X.509 certificates without importing them into Keychain"
  homepage "https://github.com/cloudguyus/CertScribe"

  depends_on macos: :sequoia

  app "CertScribe.app"

  zap trash: "~/Library/Preferences/com.cloudguyus.CertScribe.plist"
end
