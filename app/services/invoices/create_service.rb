# frozen_string_literal: true

module Invoices
  class CreateService
    def initialize(invoice_params:)
      @params = invoice_params
      customer_valid!
      date_must_be_valid!
    end

    def execute!
      new_invoice.save!
      publish_invoice_completed
      new_invoice
    end

    private

    def new_invoice
      @new_invoice ||= Invoice.new(@params)
    end

    def publish_invoice_completed
      InvoiceCreatedEvent.new(new_invoice).publish!
    end

    def customer_valid!
      id = @params[:customer_id]

      Sdk::Customer.find(id)
    rescue Sdk::ResourceNotFound
      raise ActiveRecord::RecordNotFound, "Couldn't find Customer with 'id'= #{ id }"
    end

    def date_must_be_valid!
      date = @params[:issued_at]

      Date.parse(date)
    rescue Date::Error => e
      raise ArgumentError, "issued_at: #{date}, #{e.message} (expected YYYY-MM-DD)"
    end
  end
end
