# frozen_string_literal: true

class CreateInvoices < ActiveRecord::Migration[8.0]
  def change
    create_table :invoices do |t|
      t.integer :customer_id, null: false
      t.decimal :total_amount, null: false
      t.date :issued_at, null: false

      t.timestamps
    end
  end
end
