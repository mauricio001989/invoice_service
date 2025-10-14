# frozen_string_literal: true

# ======================================================================
# 📌  NOTE: Shared context for Swagger example response parameters
# ======================================================================
#
# ℹ️ NOTE: This shared context defines the Swagger/OpenAPI response body.
# ℹ️ NOTE: It expects a `schema_path` argument that points to a JSON schema file under `spec/schemas/api/`.
# ℹ️ NOTE: The schema is loaded at runtime and applied directly to the parameter definition.
#
# 💡 EXAMPLE USAGE:
#
#   RSpec.describe 'POST /api/...', type: :request do
#     path '/api/../..' do
#      ...
#
#       post 'Create...' do
#         tags '...'
#
#         ...
#
#         response '401', 'unauthorized' do
#           include_context 'with swagger response example', 'v1/error' 👈  <== IT IS IMPLEMENTED HERE.
#
#           ...
#         end
#       end
#     end
#   end
#
# ⚠️ IMPORTANT: Consider validating that the provided `schema_path` actually exists.
#
shared_context 'with swagger response example' do |schema_path|
  produces 'application/json'
  schema load_json_symbolized("spec/schemas/api/#{ schema_path }.json")
end
