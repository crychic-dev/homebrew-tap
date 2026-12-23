# Casks have no mirror stanza: try our mirror, then the GitHub release it copies.
class CrychicDownloadStrategy < CurlDownloadStrategy
  def initialize(url, name, version, **meta)
    super(url, name, version, **meta, mirrors: [url.delete_prefix("https://updates.crychic.moe/m/")] - [url])
  end
end

cask "crychic@canary" do
  version "2026.1223.152550,2026.1223.152550"
  sha256 "428331215ca02f83190fceffaaea1a47d0950f57f3d26fdd5a4f2d6233882184"

  url "https://updates.crychic.moe/canary/canary-20261223.152550-28d0588/crychic-canary-20261223.152550-28d0588-darwin-aarch64.dmg",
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
