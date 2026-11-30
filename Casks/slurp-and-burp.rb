cask "slurp-and-burp" do
  version "1.0.0"
  sha256 "007092855f564498204f1ef6b3a03d3b9d35112ab6c780ceb2ae87ddc3a85de1"

  url "https://github.com/cloudguyus/SlurpAndBurp/releases/download/v#{version}/SlurpAndBurp-#{version}-macOS.zip"
  name "Slurp & Burp"
  desc "Hole-swallowing arcade game with a burp at the end of every level"
  homepage "https://github.com/cloudguyus/SlurpAndBurp"

  depends_on macos: :sequoia

  app "SlurpAndBurp.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/SlurpAndBurp.app"],
        must_succeed: false
  end

  zap trash: "~/Library/Preferences/com.cloudguyus.SlurpAndBurpMac.plist"

  caveats <<~EOS
    Slurp & Burp is ad-hoc signed until a Developer ID is added. If macOS blocks the first open, right-click Slurp & Burp in Applications and choose Open.
  EOS
end
