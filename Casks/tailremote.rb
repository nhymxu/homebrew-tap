cask "tailremote" do
  version "2.6.1"
  sha256 :no_check

  url "https://github.com/LewisOrton/tailremote/releases/download/v#{version}/TailRemote-#{version}-arm64.zip",
      verified: "github.com/LewisOrton/tailremote/"
  name "TailRemote"
  desc "Ultra-lightweight, zero-relay P2P remote desktop host over Tailscale or LAN"
  homepage "https://tailremote.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "TailRemote.app"
  binary "#{appdir}/TailRemote.app/Contents/MacOS/TailRemote", target: "tailremote"

  zap trash: [
    "~/Library/Application Support/TailRemote",
    "~/Library/Caches/com.reddawn.tailremote",
    "~/Library/Preferences/com.reddawn.tailremote.plist",
  ]
end
