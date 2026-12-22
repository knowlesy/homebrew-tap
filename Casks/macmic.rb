cask "macmic" do
  version "1.1.0"
  sha256 "6166da9e9cd21437f58618fc4da82b48b389d74af14ad0fddcb23390935d8824"

  url "https://github.com/knowlesy/homebrew-tap/releases/download/macmic-v#{version}/MacMic-#{version}.zip"
  name "MacMic"
  desc "Sleek, hyper-optimized 10-band audio equalizer and recorder"
  homepage "https://github.com/knowlesy/mac-mic"

  depends_on arch: :arm64
  depends_on :macos

  app "MacMic.app"

  zap trash: "~/Library/Saved Application State/com.example.MacMic.savedState"

  caveats <<~EOS
    The app is ad-hoc signed and not notarised, so macOS may ask you to allow
    it the first time (System Settings > Privacy & Security).
  EOS
end
