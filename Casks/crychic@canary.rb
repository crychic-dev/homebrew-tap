# Casks have no mirror stanza: try our mirror, then the GitHub release it copies.
class CrychicDownloadStrategy < CurlDownloadStrategy
  def initialize(url, name, version, **meta)
    super(url, name, version, **meta, mirrors: [url.delete_prefix("https://updates.crychic.moe/m/")] - [url])
  end
end

cask "crychic@canary" do
  version "2026.1228.135857,2026.1228.135857"
  sha256 "215db113505dcb8c8d2072d28fe5f5988adf47772709b3ebad9835709d2f0132"

  url "https://updates.crychic.moe/canary/canary-20261228.135857-62ac6c8/crychic-canary-20261228.135857-62ac6c8-darwin-aarch64.dmg",
      using: CrychicDownloadStrategy
  name "Crychic"
  desc "Matrix client"
  homepage "https://github.com/crychic-dev/crychic"

  auto_updates true
  conflicts_with cask: [
    "crychic",
    "crychic@beta",
  ]
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Crychic.app"

  caveats <<~EOS
    Crychic is not notarized. If macOS blocks it, run:
      xattr -dr com.apple.quarantine "#{appdir}/Crychic.app"
  EOS
end
