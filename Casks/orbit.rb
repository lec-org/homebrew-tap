cask "orbit" do
  arch arm: "arm64", intel: "x64"

  version "0.2.7"
  sha256 arm:   "fe6e5bce35cced2b890b423166841cad50c24432d0f0b9aa5bbe0761a3b27d74",
         intel: "f834faec791821c6d5b71ae051ce30f77be5d7ad13938db8df8cdfb9889fb50e"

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
