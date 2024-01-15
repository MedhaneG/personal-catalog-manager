require "json"

class Storage
  DIR = "data"

  def initialize
    Dir.mkdir(DIR) unless Dir.exist?(DIR)
  end

  def save(name, data)
    File.write("#{DIR}/#{name}.json", JSON.pretty_generate(data))
  end

  def load(name)
    path = "#{DIR}/#{name}.json"
    return [] unless File.exist?(path)
    JSON.parse(File.read(path)).map { |d| yield(d) }
  rescue
    []
  end
end


# Format
