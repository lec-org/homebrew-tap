cask "orbit" do
  arch arm: "arm64", intel: "x64"

  version "0.2.6"
  sha256 arm:   "4c6240371d10b6a062b2b2cba9ecf6e6ff01d4a11746de0b7d3e981f1967eb04",
         intel: "ecc795ddffef59b47fd13927fd8eff63439172eba9bce003d7493bb442502f7e"

  url "https://github.com/lec-org/lec-orbit/releases/download/v#{version}/Orbit-#{version}-mac-#{arch}.dmg"
  name "Orbit"
  desc "LEC 软件工作室统一桌面工作台与 LecSSO 原生桌面认证器"
  homepage "https://lec-org.github.io/lec-orbit/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Orbit.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Orbit.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/Orbit",
    "~/Library/Preferences/top.lecspace.orbit.plist",
    "~/Library/Saved Application State/top.lecspace.orbit.savedState",
  ]
end
