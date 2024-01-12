class Author
  attr_accessor :first_name, :last_name, :items
  attr_reader :id

  def initialize(first_name, last_name)
    @id = Random.rand(1..10000)
    @first_name = first_name
    @last_name = last_name
    @items = []
  end

  def add_item(item)
    @items << item
    item.author = self
  end

  def full_name
    "#{@first_name} #{@last_name}"
  end

  def to_s
    "#{full_name} (#{@items.length} items)"
  end
end
