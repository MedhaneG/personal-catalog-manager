require_relative "item"

class MusicAlbum < Item
  attr_accessor :title, :on_spotify

  def initialize(title, on_spotify, publish_date)
    super(publish_date)
    @title = title
    @on_spotify = on_spotify
  end

  def can_be_archived?
    super && @on_spotify
  end

  def to_s
    "[Album] #{@title} (#{@publish_date.year})#{@on_spotify ? " [Spotify]" : ""}"
  end
end
