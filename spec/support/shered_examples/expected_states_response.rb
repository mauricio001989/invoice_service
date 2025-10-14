RSpec.shared_examples 'expect specific HTTP status' do |status|
  run_test! do |response|
    expect(response).to have_http_status(status)
  end
end
