require_relative "../book"

RSpec.describe Book do
  let(:book) { Book.new("Ruby", "Pragmatic", "2020-01-01") }

  it "has a title" do
    expect(book.title).to eq("Ruby")
  end

  it "has a publisher" do
    expect(book.publisher).to eq("Pragmatic")
  end
end
