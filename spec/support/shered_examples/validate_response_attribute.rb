shared_examples 'validate response attribute' do |attribute, expected_value|
  run_test! do |response|
    value = expected_value.is_a?(Proc) ? instance_exec(&expected_value) : expected_value

    expect(json_response[attribute]).to eq(value)
  end
end
