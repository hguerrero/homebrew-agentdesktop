cask "agentdesktop" do
  arch arm: "arm64", intel: "amd64"

  version "0.8.1"
  sha256 arm:   "3a60b24f833dc88ea6e73b49b91248013c203c741e72002436ffbb923baebd15",
         intel: "9d815396a40ff6147542665861269d9b5acb58d206dd5ecd979f48f7f41d9fde"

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
