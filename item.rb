require "date"

class Item
  attr_accessor :genre, :author, :label, :publish_date
  attr_reader :id

  def initialize(publish_date)
    @id = Random.rand(1..10000)
    @publish_date = Date.parse(publish_date)
    @archived = false
  end

  def can_be_archived?
    Date.today.year - @publish_date.year > 10
  end

  def move_to_archive
    @archived = true if can_be_archived?
  end
end


# Archive fix
