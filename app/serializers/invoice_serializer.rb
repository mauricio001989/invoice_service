# frozen_string_literal: true

class InvoiceSerializer < ActiveModel::Serializer
  attribute :id
  attribute :customer_id
  attribute :total_amount
  attribute :issued_at
end
