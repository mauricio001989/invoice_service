# frozen_string_literal: true

module PagyLimitOverride
  private

  def pagy_get_limit(vars)
    if params[:items].present? && params[:items].to_i > 0
      [ [ params[:items].to_i, Pagy::DEFAULT[:limit].to_i ].min, 5 ].max
    else
      super
    end
  end
end

Pagy::Backend.prepend(PagyLimitOverride)
