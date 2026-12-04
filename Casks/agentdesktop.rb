cask "agentdesktop" do
  arch arm: "arm64", intel: "amd64"

  version "0.8.0"
  sha256 arm:   "d42fbdc4ca60c9c870909947329354413c9e587cb579dfe84d53e21cc8076f1a",
         intel: "8aa9376edacc6e43457984a27651a23488c2cee8024092a2a5ff986b93d5ddcf"

  url "https://github.com/agentdesktop-dev/agentdesktop/releases/download/v#{version}/agentdesktop-macos-#{arch}.pkg"
  name "Agentdesktop"
  desc "Visibility and management layer for AI tools across a desktop fleet"
  homepage "https://agentdesktop.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  pkg "agentdesktop-macos-#{arch}.pkg"
  binary "#{appdir}/agentdesktop.app/Contents/MacOS/agentdesktop"

  uninstall launchctl: "dev.agentdesktop.daemon",
            quit:      "dev.agentdesktop.tray",
            pkgutil:   "dev.agentdesktop.installer"

  zap trash: [
    "/etc/agentdesktop",
    "/var/lib/agentdesktop",
  ]
end
