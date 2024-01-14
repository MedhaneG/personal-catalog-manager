require_relative "../music_album"
RSpec.describe MusicAlbum do
  let(:album) { MusicAlbum.new("Abbey Road", true, "1969-09-26") }
  it("has title") { expect(album.title).to eq("Abbey Road") }
  it("is on spotify") { expect(album.on_spotify).to be true }
end
