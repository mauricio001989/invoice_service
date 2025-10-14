# frozen_string_literal: true

class BasePermittedParams
  class << self
    def permit(params:)
     validate_require_params!(params:)

      params.permit(self::PERMITTED_PARAMS.dup)
    end

    private

    def validate_require_params!(params:)
      return unless const_defined?(:REQUIRED_PARAMS)

      params.require(self::REQUIRED_PARAMS.dup)
    end
  end
end
