# Casks have no mirror stanza: try our mirror, then the GitHub release it copies.
class CrychicDownloadStrategy < CurlDownloadStrategy
  def initialize(url, name, version, **meta)
    super(url, name, version, **meta, mirrors: [url.delete_prefix("https://updates.crychic.moe/m/")] - [url])
  end
end

cask "crychic@canary" do
  version "2027.101.74012,2027.101.74012"
  sha256 "1ca4b8e4a5ff50b31c512805d45a29d3dffe978a9a31370b29be3e58a7880fbf"

  url "https://updates.crychic.moe/canary/canary-20270101.074012-bc5de48/crychic-canary-20270101.074012-bc5de48-darwin-aarch64.dmg",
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
