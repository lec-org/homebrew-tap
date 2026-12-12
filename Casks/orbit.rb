cask "orbit" do
  arch arm: "arm64", intel: "x64"

  version "0.2.9"
  sha256 arm:   "98e1c1d226573d3ae7d6ec5d6af684acc4eea07455b3fc7c94428ea603d483eb",
         intel: "771d807cab401cd07828c903af3fc5117d0bfd8fcb9c94a09b0306f358a2e7ab"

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
