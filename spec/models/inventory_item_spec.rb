# frozen_string_literal: true

require 'rails_helper'

RSpec.describe InventoryItem, type: :model do
  before do
    create(:inventory_item)
  end

  it { is_expected.to belong_to(:user) }

  describe 'validations' do
    it { is_expected.to validate_presence_of(:name) }
    it { is_expected.to validate_uniqueness_of(:name).scoped_to(:user_id) }
    it { is_expected.to validate_length_of(:name).is_at_least(1).is_at_most(100) }
    it { is_expected.to validate_inclusion_of(:place).in_array([true, false]) }
  end
end
