require_relative "item"

class Book < Item
  attr_accessor :title, :publisher

  def initialize(title, publisher, publish_date)
    super(publish_date)
    @title = title
    @publisher = publisher
  end

  def can_be_archived?
    super && @publisher == "Unknown"
  end

  def to_s
    "[Book] #{@title} (#{@publisher}, #{@publish_date.year})"
  end
end
