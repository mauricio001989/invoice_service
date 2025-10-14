shared_examples 'change records count' do |model, difference|
  it "changes #{model} count by #{difference}" do
    expect { service.execute! }.to change(model, :count).by(difference)
  end
end
