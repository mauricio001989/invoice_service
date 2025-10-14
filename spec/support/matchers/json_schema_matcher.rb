# frozen_string_literal: true

RSpec::Matchers.define :match_json_schema do |schema|
  match do |payload|
    schema_directory = Rails.root.join("spec/schemas/#{ schema }")
    schema_file = File.read(schema_directory)

    schemer = JSONSchemer.schema(schema_file)
    @issues = schemer.valid?(JSON.parse(payload.to_json))
    @issues
  end
end
