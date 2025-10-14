# frozen_string_literal: true

module Api
  module V1
    class ApiController < ApplicationController
      before_action :set_locale

      include ErrorHandler
      include Pagy::Backend

      private

      def set_locale
        I18n.locale = request.headers['X-Accept-Language']&.to_sym || :es
      end

      def pagination(scope:)
        pagy, records = pagy(scope)
        pagy_headers_merge(pagy)

        records
      end
    end
  end
end
