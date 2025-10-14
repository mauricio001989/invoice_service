# frozen_string_literal: true

class InvoiceCreatedEvent
  include Rabbitmq::Event

  ROUTING_KEY = 'invoice-service.invoice.created'

  def initialize(invoice)
    @payload = JSON.parse(build_payload(invoice).to_json)
  end

  private

  def build_payload(invoice)
    {
      event_id: "inv_#{invoice.id}_#{SecureRandom.hex(4)}",
      event_type: "invoice.created",
      invoice_id: invoice.id,
      customer_id: invoice.customer_id,
      total_amount: invoice.total_amount,
      issued_at: invoice.issued_at,
      timestamp: Time.current.iso8601
    }
  end
end
