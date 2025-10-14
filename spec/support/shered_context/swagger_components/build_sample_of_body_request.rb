# frozen_string_literal: true

# ======================================================================
# 📌 NOTE: Shared context for Swagger example request parameters
# ======================================================================
#
# ℹ️ NOTE: This shared context defines the Swagger/OpenAPI request body parameter `:payload`.
# ℹ️ NOTE: It expects a `schema_path` argument that points to a JSON schema file under `spec/schemas/api/`.
# ℹ️ NOTE: The schema is loaded at runtime and applied directly to the parameter definition.
#
# 💡 EXAMPLE USAGE:
#
#   RSpec.describe 'POST /api/...', type: :request do
#     path '/api/../..' do
#       let(:payload) { { request parameters } } 🔥 <== PAYLOAD PARAMS
#
#       post 'Create...' do
#         tags '...'
#
#         include_context 'with swagger request example', 'api/...' 👈 <== IT IS IMPLEMENTED HERE.
#
#         response '200', 'ok' do
#           ...
#         end
#       end
#     end
#   end
#
# ⚠️ IMPORTANT: Consider validating that the provided `schema_path` actually exists.
# ⚠️ IMPORTANT: Validate that 'let(:payload)' actually is present in your spec.
#
shared_context 'with swagger request example' do |schema_path|
  consumes 'application/json'

  parameter name: :payload,
            in: :body,
            schema: load_json_symbolized("spec/schemas/api/#{schema_path}.json")
end
