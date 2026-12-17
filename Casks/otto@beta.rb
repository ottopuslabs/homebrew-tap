# Homebrew cask template. The release workflow fills in {{…}} and attaches the result to the
# GitHub Release; the tap (<owner>/homebrew-tap) picks it up from there.
cask "otto@beta" do
  version "0.1.0-rc.1"
  sha256 "7d602cb827abdec876fbd9dd23044629b58bf74bb5b70b9f1ae9aed3c93b8019"

  url "https://github.com/ottopuslabs/otto-gui/releases/download/v#{version}/Otto-#{version}.dmg"
  name "Otto"
  desc "Fast native Git client for working alongside AI coding agents"
  homepage "https://github.com/ottopuslabs/otto-gui"

  depends_on macos: ">= :sonoma"

  app "Otto.app"

  # unsigned-begin: removed by the release workflow when the build is notarized
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Otto.app"]
  end

  caveats "This build is not notarized; the cask removed the quarantine flag so it opens."
  # unsigned-end

  zap trash: "~/Library/Preferences/io.github.ottopuslabs.Otto.plist"
end
