# Homebrew cask template. The release workflow fills in {{…}} and attaches the result to the
# GitHub Release; the tap (<owner>/homebrew-tap) picks it up from there.
cask "otto@0.4.0" do
  version "0.4.0"
  sha256 "459dd859d0527d87bd7acf7df3cc478d8fea51119bbdc92959d163d198eec7f4"

  url "https://github.com/ottopuslabs/otto-gui/releases/download/v#{version}/Otto-#{version}.dmg"
  name "Otto"
  desc "Fast native Git client for working alongside AI coding agents"
  homepage "https://github.com/ottopuslabs/otto-gui"

  depends_on macos: :sonoma

  app "Otto.app"
  # unsigned-begin: removed by the release workflow when the build is notarized

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Otto.app"]
  end
  # unsigned-end

  zap trash: "~/Library/Preferences/io.github.ottopuslabs.Otto.plist"
  # unsigned-begin

  caveats "This build is not notarized; the cask removed the quarantine flag so it opens."
  # unsigned-end
end
