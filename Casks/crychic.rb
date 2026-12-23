# Casks have no mirror stanza: try our mirror, then the GitHub release it copies.
class CrychicDownloadStrategy < CurlDownloadStrategy
  def initialize(url, name, version, **meta)
    super(url, name, version, **meta, mirrors: [url.delete_prefix("https://updates.crychic.moe/m/")] - [url])
  end
end

cask "crychic" do
  version "0.1.0,2026.1222.162256"
  sha256 "b0b947a886d76ff752395aa49411beea7d36ec270d2a231c0db5ac18d6dab951"

  url "https://updates.crychic.moe/m/https://github.com/crychic-dev/crychic/releases/download/v0.1.0/crychic-0.1.0-darwin-aarch64.dmg",
      using: CrychicDownloadStrategy
  name "Crychic"
  desc "Matrix client"
  homepage "https://github.com/crychic-dev/crychic"

  auto_updates true
  conflicts_with cask: [
    "crychic@beta",
    "crychic@canary",
  ]
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Crychic.app"

  caveats <<~EOS
    Crychic is not notarized. If macOS blocks it, run:
      xattr -dr com.apple.quarantine "#{appdir}/Crychic.app"
  EOS
end
