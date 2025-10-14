# frozen_string_literal: true

# ======================================================================
# 📌 NOTE: Shared context for Swagger pagination query parameters
# ======================================================================
#
# ℹ️ NOTE: This context defines optional query parameters for pagination.
#          It declares the following parameters:
#            - `items` → Number of records to return per page
#            - `page`  → Page number to retrieve
#
# 💡 EXAMPLE USAGE:
#
#   RSpec.describe 'GET /api/../..', type: :request do
#     path '/api/../..' do
#       get 'Index...' do
#         tags '...'
#
#         include_context 'with swagger pagination query params' 👈 <== IT IS IMPLEMENTED HERE.
#
#         response '200', 'ok' do
#           ...
#         end
#       end
#     end
#   end
#
# ⚠️ IMPORTANT: This context is only necessary in `Index` request.
#
shared_context 'with swagger pagination query params' do
  parameter name: :items, in: :query, type: :string, required: false
  parameter name: :page,  in: :query, type: :string, required: false
end
