# frozen_string_literal: true

require 'pagy/extras/headers'
require 'pagy/extras/overflow'

# Headers response
Pagy::DEFAULT[:headers] = {
  page:  'Current-Page',
  limit: 'Page-Limit',
  count: 'Total-Count',
  pages: 'Total-Pages'
}

# Params defaults
Pagy::DEFAULT[:limit]    = ENV.fetch('MAX_ITEMS_PAGINATION')
Pagy::DEFAULT[:overflow] = :last_page
Pagy::DEFAULT[:page_param] = :page
