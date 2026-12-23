# frozen_string_literal: true

require "download_strategy"
require "json"
require "uri"

class MetaMuseDownloadStrategy < CurlDownloadStrategy
  DMG_URL_PATTERN = %r{\Ahttps://[a-z0-9.-]+\.fbcdn\.net/[^\s"]+/Muse-[^/"]+\.dmg(?:\?[^\s"]+)?\z}i

  private

  def resolve_url_basename_time_file_size(url, timeout: nil)
    if url == self.url
      end_time = Time.now + timeout if timeout
      dmg_url = resolve_dmg_url(timeout: timeout)
      resolved_url, basename, time, file_size, content_type, is_redirection =
        super(dmg_url, timeout: Utils::Timer.remaining!(end_time))
      path_basename = File.basename(URI.parse(resolved_url).path)
      basename = path_basename if path_basename.end_with?(".dmg")
      [resolved_url, basename, time, file_size, content_type, is_redirection]
    else
      super
    end
  end

  def resolve_dmg_url(timeout: nil)
    return @resolved_dmg_url if @resolved_dmg_url

    html = curl_output(
      "--silent", "--location", url,
      header:  "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8",
      timeout: timeout || Utils::Timer.remaining!(@fetch_end_time)
    ).stdout

    dmg_url = extract_dmg_url(html)
    raise CurlDownloadStrategyError.new(url, "Could not find Muse macOS DMG downloadURL in page JSON.") if dmg_url.nil?

    @resolved_dmg_url = dmg_url
  end

  def extract_dmg_url(html)
    html.scan(%r{<script[^>]*type="application/json"[^>]*>(.*?)</script>}m).each do |match|
      raw = match.first
      next unless raw.include?("downloadURL") && raw.include?(".dmg")

      parsed = JSON.parse(raw)
      found = find_dmg_url(parsed)
      return found if found
    rescue JSON::ParserError
      next
    end

    nil
  end

  def find_dmg_url(node)
    case node
    when Hash
      url = node["downloadURL"]
      return url if url.is_a?(String) && DMG_URL_PATTERN.match?(url)

      node.each_value do |value|
        found = find_dmg_url(value)
        return found if found
      end
    when Array
      node.each do |item|
        found = find_dmg_url(item)
        return found if found
      end
    end

    nil
  end
end
