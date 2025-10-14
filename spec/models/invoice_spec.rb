require 'rails_helper'

RSpec.describe Invoice, type: :model do
  let(:invoice) { create(:invoice) }

  describe 'Validations' do
    subject { invoice }

    it { is_expected.to validate_length_of(:issued_at) }
    it { is_expected.to validate_length_of(:customer_id) }
    it { is_expected.to validate_length_of(:total_amount) }
  end

  describe 'factory' do
    it 'has a valid factory' do
      expect(build(:invoice)).to be_valid
    end
  end
end
