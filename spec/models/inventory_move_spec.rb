# frozen_string_literal: true

require 'rails_helper'

RSpec.describe InventoryMove, type: :model do
  it { is_expected.to belong_to(:item) }
  it { is_expected.to belong_to(:place).optional }

  context 'when validating Place', :aggregate_failures do
    let(:move) { build(:inventory_move) }

    it 'passes with correct values' do
      expect(move).to be_valid
    end

    it 'fails when place belongs to other user' do
      move.place = create(:item, :place)
      expect(move).not_to be_valid
      expect(move.errors.messages).to have_key(:place)
    end

    it 'fails when place is a regular item' do
      move.place = create(:item, user: move.user)
      expect(move).not_to be_valid
      expect(move.errors.messages).to have_key(:place)
    end
  end
end
