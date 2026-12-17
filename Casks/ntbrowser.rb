cask "ntbrowser" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.1"
  sha256 arm:   "724f140ded4390477580c02945b2cc38662308849bd19cadd597dd8108110ee1",
         intel: "951ae32a5fee4330b028dc3fa967fcdbbb7551822b3aec0563b6dc7bed521d75"

  url "https://github.com/NimbleTerminal/ntbrowser/releases/download/v#{version}/ntbrowser_#{version}_darwin_#{arch}.tar.gz"
  name "ntbrowser"
  desc "Terminal web browser with confined media playback"
  homepage "https://github.com/NimbleTerminal/ntbrowser"

  binary "ntbrowser"
  binary "glynx"
  binary "ntbrowser-media"

  caveats <<~EOS
    For video playback, install libmpv with: brew install mpv
    Keep ntbrowser and ntbrowser-media installed together.
  EOS
end
