# frozen_string_literal: true

class Invoice < ApplicationRecord
  validates :issued_at, :customer_id, :total_amount, presence: true
  validates :total_amount, numericality: { greater_than: 0 }

  scope :by_issued_at, ->(from, to) { where('DATE(issued_at) BETWEEN ? AND ?', from, to) }
end
