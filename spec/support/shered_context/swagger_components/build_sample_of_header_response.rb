# ======================================================================
# 📌 NOTE: Shared Context: with swagger pagination response headers
# ======================================================================
#
# ℹ️ NOTE: This context defines the page headers response by the API.
#          It declares the following parameters:
#           - Current-Page : The number of the page currently returned in the response.
#           - Page-Limit   : The maximum number of items that can be included in a single page.
#           - Total-Count  : The total number of records available for the request.
#           - Total-Pages  : The total number of pages available based on the current Page-Limit.
# 💡 EXAMPLE USAGE:
#
#   RSpec.describe 'GET /api/../..', type: :request do
#     path '/api/../..' do
#       get 'Index...' do
#         tags '...'
#
#         include_context 'with swagger pagination query params' 🔥 <== THIS IS REQUIRED.
#       end
#     end
#   end
#
# ⚠️ IMPORTANT: This context is only necessary in `Index` response.
#
shared_context 'with swagger pagination response headers and presence validation' do
  header 'Current-Page', type: :integer, description: 'Index of the current page'
  header 'Page-Limit',   type: :integer, description: 'Maximum number of items per page'
  header 'Total-Count',  type: :integer, description: 'Total number of records'
  header 'Total-Pages',  type: :integer, description: 'Total number of available pages'
end
