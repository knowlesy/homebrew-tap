cask "macmic" do
  version "1.0.0"
  
  sha256 "08edda42fa46e0e67e248f70af7205f750fe6f31a126f86f15f5d05247a2f82c"

  url "https://github.com/knowlesy/mac-mic/releases/download/v#{version}/MacMic.zip"
  name "MacMic"
  desc "Sleek, hyper-optimized 10-band audio equalizer and recorder"
  homepage "https://github.com/knowlesy/mac-mic"

  app "MacMic.app"

  zap trash: [
    "~/Library/Saved Application State/com.example.MacMic.savedState"
  ]
end
