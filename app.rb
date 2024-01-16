require_relative "book"
require_relative "music_album"
require_relative "game"
require_relative "author"
require_relative "genre"
require_relative "label"
require_relative "storage"

class App
  def initialize
    @storage = Storage.new
    @books = @storage.load("books") { |d| Book.new(d["title"], d["publisher"], d["publish_date"]) }
    @albums = @storage.load("albums") { |d| MusicAlbum.new(d["title"], d["on_spotify"], d["publish_date"]) }
    @games = @storage.load("games") { |d| Game.new(d["title"], d["multiplayer"], d["last_played"], d["publish_date"]) }
    @authors = @storage.load("authors") { |d| Author.new(d["first_name"], d["last_name"]) }
    @genres = @storage.load("genres") { |d| Genre.new(d["name"]) }
    @labels = @storage.load("labels") { |d| Label.new(d["title"], d["color"]) }
  end

  def run
    loop do
      display_menu
      choice = gets.chomp.to_i
      break if choice == 0
      handle(choice)
    end
    save_all
  end

  private

  def display_menu
    puts "\n=== Catalog Manager ==="
    puts "1. List books  2. List albums  3. List games"
    puts "4. List genres  5. List authors  6. List labels"
    puts "7. Add book  8. Add album  9. Add game"
    puts "10. Add author  11. Add genre  12. Add label"
    puts "0. Exit"
    print "> "
  end

  def handle(c)
    case c
    when 1 then @books.each { |b| puts b }
    when 2 then @albums.each { |a| puts a }
    when 3 then @games.each { |g| puts g }
    when 4 then @genres.each { |g| puts g }
    when 5 then @authors.each { |a| puts a }
    when 6 then @labels.each { |l| puts l }
    when 7 then add_book
    when 8 then add_album
    when 9 then add_game
    when 10 then add_author
    when 11 then add_genre
    when 12 then add_label
    end
  end

  def add_book
    print "Title: "; title = gets.chomp
    print "Publisher: "; pub = gets.chomp
    print "Publish date (YYYY-MM-DD): "; date = gets.chomp
    @books << Book.new(title, pub, date)
    puts "Book added!"
  end

  def add_album
    print "Title: "; title = gets.chomp
    print "On Spotify? (y/n): "; spotify = gets.chomp.downcase == "y"
    print "Publish date: "; date = gets.chomp
    @albums << MusicAlbum.new(title, spotify, date)
    puts "Album added!"
  end

  def add_game
    print "Title: "; title = gets.chomp
    print "Multiplayer? (y/n): "; mp = gets.chomp.downcase == "y"
    print "Last played (YYYY-MM-DD): "; lp = gets.chomp
    print "Publish date: "; date = gets.chomp
    @games << Game.new(title, mp, lp, date)
    puts "Game added!"
  end

  def add_author
    print "First name: "; fn = gets.chomp
    print "Last name: "; ln = gets.chomp
    @authors << Author.new(fn, ln)
    puts "Author added!"
  end

  def add_genre
    print "Genre name: "; name = gets.chomp
    @genres << Genre.new(name)
    puts "Genre added!"
  end

  def add_label
    print "Label title: "; title = gets.chomp
    print "Color: "; color = gets.chomp
    @labels << Label.new(title, color)
    puts "Label added!"
  end

  def save_all
    @storage.save("books", @books.map { |b| { title: b.title, publisher: b.publisher, publish_date: b.publish_date.to_s } })
    @storage.save("albums", @albums.map { |a| { title: a.title, on_spotify: a.on_spotify, publish_date: a.publish_date.to_s } })
    @storage.save("games", @games.map { |g| { title: g.title, multiplayer: g.multiplayer, last_played: g.last_played_at.to_s, publish_date: g.publish_date.to_s } })
    @storage.save("authors", @authors.map { |a| { first_name: a.first_name, last_name: a.last_name } })
    @storage.save("genres", @genres.map { |g| { name: g.name } })
    @storage.save("labels", @labels.map { |l| { title: l.title, color: l.color } })
  end
end


# Validation

# Search

# Author linking

# Total count
