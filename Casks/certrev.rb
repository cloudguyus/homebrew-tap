cask "certrev" do
  version "1.1.1"
  sha256 "7fd1db5e65d7be711e55aedc2db63073c43dbf916f47e16fb4f0a6ad0ebf7f2e"

  url "https://github.com/cloudguyus/MacOSCertRev/releases/download/v#{version}/CertRev-#{version}.zip"
  name "CertRev"
  desc "Inspect X.509 certificates without importing them into Keychain"
  homepage "https://github.com/cloudguyus/MacOSCertRev"

  depends_on macos: :sequoia

  app "CertRev.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/CertRev.app"],
        must_succeed: false
  end

  zap trash: "~/Library/Preferences/com.cloudguyus.MacOSCertRev.plist"

  caveats <<~EOS
    CertRev is ad-hoc signed until a Developer ID is added. If macOS blocks the first open, right-click CertRev in Applications and choose Open.
  EOS
end
