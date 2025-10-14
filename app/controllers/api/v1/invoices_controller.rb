# frozen_string_literal: true

module Api
  module V1
    class InvoicesController < ApiController
      has_scope :by_issued_at, using: %i[from to], type: :hash

      def index
        scope = apply_scopes(Invoice.order(issued_at: :desc))

        render json: pagination(scope:)
      end

      def show
        render json: Invoice.find(params[:id])
      end

      def create
        invoice = Invoices::CreateService.new(invoice_params:).execute!

        render json: invoice
      end

      private

      def invoice_params
        InvoiceParams.permit(params:)
      end
    end
  end
end
