require "json"
require "yaml"

def manifest(path)
  data = JSON.parse(File.read(path))
  abort "Expected 4kd as the name in #{path}" unless data.fetch("name") == "4kd"
  data
end

def check_marketplace(path, source)
  plugins = manifest(path).fetch("plugins")
  entry = plugins.find { |plugin| plugin.fetch("name") == "4kd" }
  abort "Invalid 4kd source in #{path}" unless entry && entry.fetch("source") == source
end

check_marketplace(".agents/plugins/marketplace.json", { "source" => "local", "path" => "./4kd" })
check_marketplace(".claude-plugin/marketplace.json", "./4kd")

codex = manifest("4kd/.codex-plugin/plugin.json")
claude = manifest("4kd/.claude-plugin/plugin.json")
version = codex.fetch("version")
abort "Expected matching plugin versions" unless version == claude.fetch("version") && version.match?(/\A\d+\.\d+\.\d+\z/)
abort "Invalid Codex skill path" unless codex.fetch("skills") == "./skills/"
abort "Invalid Codex MCP path" unless codex.fetch("mcpServers") == "./.mcp.json"

icons = codex.fetch("interface").fetch_values("logo", "composerIcon") << claude.fetch("icon")
abort "Missing shared icon" unless icons.uniq == [ "./assets/icon.png" ] && File.size?("4kd/assets/icon.png")

server = JSON.parse(File.read("4kd/.mcp.json")).fetch("mcpServers")
expected = { "4kd" => { "type" => "http", "url" => "https://app.4kd.dev/mcp" } }
abort "Unexpected MCP configuration" unless server == expected

prefix, header, body = File.read("4kd/skills/4kd/SKILL.md").split(/^---$\n/, 3)
abort "Missing skill front matter" unless prefix.empty? && header && body
skill = YAML.safe_load(header)
abort "Invalid skill metadata" unless skill.fetch("name") == "4kd" && !skill.fetch("description").strip.empty?
abort "Missing skill instructions" if body.strip.empty?

puts "Validated 4kd #{version} for Codex and Claude"
