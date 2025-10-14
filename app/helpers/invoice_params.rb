# frozen_string_literal: true

class InvoiceParams < BasePermittedParams
  REQUIRED_PARAMS = %i[ customer_id total_amount issued_at]
  PERMITTED_PARAMS = %i[ customer_id total_amount issued_at]
end
