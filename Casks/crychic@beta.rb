# Casks have no mirror stanza: try our mirror, then the GitHub release it copies.
class CrychicDownloadStrategy < CurlDownloadStrategy
  def initialize(url, name, version, **meta)
    super(url, name, version, **meta, mirrors: [url.delete_prefix("https://updates.crychic.moe/m/")] - [url])
  end
end

cask "crychic@beta" do
  version "0.1.0,2026.1221.222328"
  sha256 "4e70be6aa6dec75a14936ba48bd9cd73cc47d594f9048c2deec3b9c75d1d7c26"

  url "https://updates.crychic.moe/m/https://github.com/crychic-dev/crychic/releases/download/v0.1.0-beta.3/crychic-0.1.0-beta.3-darwin-aarch64.dmg",
      using: CrychicDownloadStrategy
  name "Crychic"
  desc "Matrix client"
  homepage "https://github.com/crychic-dev/crychic"

  auto_updates true
  conflicts_with cask: [
    "crychic",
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
