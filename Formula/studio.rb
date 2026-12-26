# typed: false
# frozen_string_literal: true

require "download_strategy"
require "fileutils"
require "json"
require "net/http"
require "uri"

# Downloads release tarballs from a private GitHub repository using
# HOMEBREW_GITHUB_API_TOKEN (or falling back to an authenticated gh CLI).
class HarmonyPrivateReleaseDownloadStrategy < CurlDownloadStrategy
  def initialize(url, name, version, **meta)
    super
    match = @url.match(%r{\Ahttps://github\.com/([^/]+)/([^/]+)/releases/download/([^/]+)/(.+)\z})
    raise CurlDownloadStrategyError, "Invalid GitHub release URL: #{@url}" unless match

    @owner, @repo, @tag, @filename = match.captures
  end

  def fetch(timeout: nil, **options)
    if cached_location.exist?
      ohai "Already downloaded: #{cached_location}"
      return
    end

    token = resolve_github_token
    asset_url = resolve_asset_api_url(token)
    ohai "Downloading #{@url}"
    curl_download "--header", "Accept: application/octet-stream",
                  "--header", "Authorization: Bearer #{token}",
                  asset_url,
                  to: temporary_path,
                  timeout: timeout
    ignore_interrupts do
      cached_location.dirname.mkpath
      FileUtils.mv temporary_path, cached_location
    end
  end

  private

  def resolve_github_token
    token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s.strip
    return token unless token.empty?

    gh = ["/opt/homebrew/bin/gh", "/usr/local/bin/gh", "gh"].find do |bin|
      bin.include?("/") ? File.executable?(bin) : system("command -v #{bin} >/dev/null 2>&1")
    end
    if gh
      out = IO.popen([gh, "auth", "token"], err: File::NULL, &:read).to_s.strip
      return out if $?.success? && !out.empty?
    end

    raise CurlDownloadStrategyError, <<~EOS
      A GitHub token with read access to #{@owner}/#{@repo} is required to download #{@filename}.
      Export HOMEBREW_GITHUB_API_TOKEN or authenticate with 'gh auth login':
        export HOMEBREW_GITHUB_API_TOKEN="$(gh auth token)"
        brew install tecmie/tools/studio
    EOS
  end

  def resolve_asset_api_url(token)
    uri = URI("https://api.github.com/repos/#{@owner}/#{@repo}/releases/tags/#{@tag}")
    request = Net::HTTP::Get.new(uri)
    request["Accept"] = "application/vnd.github+json"
    request["Authorization"] = "Bearer #{token}"
    request["X-GitHub-Api-Version"] = "2022-11-28"

    response = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
      http.request(request)
    end
    unless response.is_a?(Net::HTTPSuccess)
      raise CurlDownloadStrategyError,
            "GitHub API returned #{response.code} looking up release #{@tag} in #{@owner}/#{@repo}"
    end

    release = JSON.parse(response.body)
    asset = (release["assets"] || []).find { |a| a["name"] == @filename }
    unless asset
      raise CurlDownloadStrategyError,
            "Release asset '#{@filename}' not found in #{@owner}/#{@repo}@#{@tag}"
    end

    "https://api.github.com/repos/#{@owner}/#{@repo}/releases/assets/#{asset["id"]}"
  end
end

class Studio < Formula
  desc "CLI, MCP stdio bridge and local UI proxy for Harmony"
  homepage "https://github.com/koolamusic/harmony"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/koolamusic/harmony/releases/download/v0.1.0/studio-darwin-arm64.tar.gz",
          using: HarmonyPrivateReleaseDownloadStrategy
      sha256 "07314e0c393bb0b5893f94e4c52a715936f48e58e1b3130db820166d3f467ef5"
    end

    on_intel do
      url "https://github.com/koolamusic/harmony/releases/download/v0.1.0/studio-darwin-x86_64.tar.gz",
          using: HarmonyPrivateReleaseDownloadStrategy
      sha256 "767b4aa9957040c9d4334054ffcc777429b29ab1c443b86aa2d0fd29a45dbc8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/koolamusic/harmony/releases/download/v0.1.0/studio-linux-arm64.tar.gz",
          using: HarmonyPrivateReleaseDownloadStrategy
      sha256 "eaab4b6c747ae63768760b80d61de8f44a3ef4923789331775ab9a3325974f6b"
    end

    on_intel do
      url "https://github.com/koolamusic/harmony/releases/download/v0.1.0/studio-linux-x86_64.tar.gz",
          using: HarmonyPrivateReleaseDownloadStrategy
      sha256 "daa232568ccb13310fcb4ab333e40d0860e05c778b7073a745102d5e1cdc8bd3"
    end
  end

  def install
    bin.install "studio"
  end

  test do
    assert_match "studio", shell_output("#{bin}/studio --version")
  end
end
