require "json"
require "net/http"

# Fetches GitHub user and repository metadata at build time and exposes it as
# `site.data.github.users[login]` and `site.data.github.repos[owner/name]`.
# Replaces the external github-readme-stats images, which are unreliable.
# Set GITHUB_TOKEN to avoid API rate limits. Failures degrade gracefully: the
# templates fall back to plain links when data is missing.
module Jekyll
  class GitHubMetadataGenerator < Generator
    safe true
    priority :high

    API = "https://api.github.com".freeze

    def generate(site)
      config = site.data["repositories"] || {}
      users = {}
      repos = {}

      Array(config["github_users"]).each do |login|
        data = fetch("/users/#{login}")
        users[login] = data if data
      end

      Array(config["github_repos"]).each do |full_name|
        data = fetch("/repos/#{full_name}")
        repos[full_name] = data if data
      end

      site.data["github"] = { "users" => users, "repos" => repos }
    end

    private

    def fetch(path)
      uri = URI("#{API}#{path}")
      request = Net::HTTP::Get.new(uri)
      request["Accept"] = "application/vnd.github+json"
      request["User-Agent"] = "jekyll-github-metadata"
      token = ENV["GITHUB_TOKEN"]
      request["Authorization"] = "Bearer #{token}" if token && !token.empty?

      response = Net::HTTP.start(uri.host, uri.port, use_ssl: true, open_timeout: 10, read_timeout: 10) do |http|
        http.request(request)
      end

      unless response.is_a?(Net::HTTPSuccess)
        Jekyll.logger.warn "GitHub metadata:", "#{path} returned #{response.code}"
        return nil
      end

      JSON.parse(response.body)
    rescue StandardError => e
      Jekyll.logger.warn "GitHub metadata:", "#{path} failed: #{e.message}"
      nil
    end
  end
end
