RSpec.shared_examples 'validate response length' do |value|
  run_test! do |response|
    expect(json_response.length).to eq(value)
  end
end
