cask "orbit" do
  arch arm: "arm64", intel: "x64"

  version "0.2.10"
  sha256 arm:   "4c8879f8dcb9182b546e6c82ba0e870473130c0805d48e0b6d3247a02f3b71db",
         intel: "5956463ce501eca32ccc251bd85834f3bd974445947167139af9bbda62fed2bd"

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
