require_relative "item"

class Game < Item
  attr_accessor :title, :multiplayer, :last_played_at

  def initialize(title, multiplayer, last_played_at, publish_date)
    super(publish_date)
    @title = title
    @multiplayer = multiplayer
    @last_played_at = Date.parse(last_played_at)
  end

  def can_be_archived?
    super && (Date.today.year - @last_played_at.year > 2)
  end

  def to_s
    "[Game] #{@title} (#{@publish_date.year})#{@multiplayer ? " [MP]" : ""}"
  end
end

