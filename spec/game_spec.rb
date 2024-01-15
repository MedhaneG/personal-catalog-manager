require_relative "../game"
RSpec.describe Game do
  let(:game) { Game.new("Zelda", false, "2023-06-01", "2023-05-12") }
  it("has title") { expect(game.title).to eq("Zelda") }
end
