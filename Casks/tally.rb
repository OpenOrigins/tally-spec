cask "tally" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.22"
  sha256 arm:   "edb66740aa1699ead37dd54cc99ba2462ec60eb9aa78d204cef613c400d56d75",
         intel: "63c4090dacf390cd5b0c92bb38b0ece8558ef9dd893b13c3fb2978ca38cec1b3"

  url "https://cdn.openorigins.com/releases/desktop-v#{version}/tally-desktop-macos-#{arch}.dmg"
  name "Tally"
  desc "Audit logging and usage for Codex, Claude Code, and Cursor"
  homepage "https://github.com/OpenOrigins/tally-spec"

  depends_on :macos

  app "Tally.app"
end
