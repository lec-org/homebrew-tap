cask "orbit" do
  arch arm: "arm64", intel: "x64"

  version "0.2.8"
  sha256 arm:   "e2580bdad8262a451f07b7591569a8e2759eaee17eab5721162feafff0b71689",
         intel: "19c4b8414efefd98bf91cbd064f2d706f9fbb7595ca918d8af3f9b1cdad91085"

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
