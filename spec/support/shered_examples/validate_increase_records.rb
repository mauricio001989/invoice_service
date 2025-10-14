# rubocop:disable RSpec/SharedContext
shared_examples 'increase records created' do |model, value|
  let!(:before_count) { model.count }

  describe "when increases #{model} count by #{value}" do
    run_test! do
      expect(model.count).to eq(before_count + value)
    end
  end
end
# rubocop:enable RSpec/SharedContext
