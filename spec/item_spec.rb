require_relative "../item"

RSpec.describe Item do
  let(:old_item) { Item.new("2000-01-01") }
  let(:new_item) { Item.new("2023-01-01") }

  it "old item can be archived" do
    expect(old_item.can_be_archived?).to be true
  end

  it "new item cannot be archived" do
    expect(new_item.can_be_archived?).to be false
  end
end
