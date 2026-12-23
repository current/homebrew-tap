cask "matter" do
  version "0.1.18-nightly.20261223.667014"
  sha256 "f43851ea50aa0bf82e1385efa070f1ed536b2d0c468dc448bfb876575104f6b6"

  url "https://github.com/current/matter/releases/download/v#{version}/Matter-#{version}-arm64.zip"
  name "Matter"
  desc "App for running coding agents on your own subscriptions"
  homepage "https://github.com/current/matter"

  # Every Matter release is marked as a pre-release, which :github_latest skips.
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-nightly(?:\.\d+)+)?)$/i)
    strategy :github_releases do |json, regex|
      json.filter_map do |release|
        next if release["draft"]

        release["tag_name"]&.[](regex, 1)
      end
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Matter.app"

  # Matter is self-signed, not notarized. Without this, macOS refuses the first launch
  # until you click Open Anyway in System Settings > Privacy & Security.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Matter.app"], must_succeed: false
  end

  uninstall quit: "com.current.antimatter"

  # Caches and preferences only. Chats and sign-ins stay, as the caveats say.
  zap trash: [
    "~/Library/Caches/com.current.antimatter",
    "~/Library/Caches/com.current.antimatter.ShipIt",
    "~/Library/HTTPStorages/com.current.antimatter",
    "~/Library/Preferences/com.current.antimatter.plist",
  ]

  caveats <<~EOS
    Matter is signed with its own certificate, not an Apple one, and Apple has
    not notarized it. This cask removed the quarantine flag from
    #{appdir}/Matter.app so macOS opens it without asking. To check the download
    yourself, compare the SHA-256 on the release page:
      https://github.com/current/matter/releases/tag/v#{version}

    Your chats and settings live in ~/.antimatter, and the app's sign-ins in
    ~/Library/Application Support/antimatter. Uninstalling keeps both, even with
    --zap. Delete them yourself if you want them gone.
  EOS
end
