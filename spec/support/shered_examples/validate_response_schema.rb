# RSpec.shared_examples 'matches JSON schema' do |json_schema_path|
RSpec.shared_examples 'the JSON schema located in' do |json_schema_path|
  describe "spec/schemas/api/#{ json_schema_path }.json" do
    run_test! do |response|
      expect(json_response).to match_json_schema("api/#{ json_schema_path }.json")
    end
  end
end
