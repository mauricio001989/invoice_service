# frozen_string_literal: true

FactoryBot.define do
  factory :invoice do
    customer_id   { Faker::Number.number(digits: 5) }
    total_amount  { Faker::Number.decimal(l_digits: 4, r_digits: 2) }
    issued_at     { Faker::Date.backward(days: 10) }
  end
end
