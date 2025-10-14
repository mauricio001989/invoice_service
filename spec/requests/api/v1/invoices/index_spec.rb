require 'swagger_helper'

RSpec.describe 'GET #Index', openapi_spec: 'api/v1/invoices/swagger.json', type: :request do
  path '/api/v1/invoices' do
    before do
      create_list(:invoice, 15, issued_at: Date.today)
      create_list(:invoice, 7, issued_at: 7.days.ago.to_date)
      create_list(:invoice, 8, issued_at: 30.days.ago.to_date)
    end

    get 'Index Invoice' do
      tags 'Invoices'

      parameter name: 'by_issued_at[from]', in: :query, required: false, type: :string, format: :date, example: '2025-10-01'
      parameter name: 'by_issued_at[to]', in: :query, required: false, type: :string, format: :date, example: '2025-10-13'

      include_context 'with swagger pagination query params'

      response '200', 'ok' do
        include_context 'with swagger pagination response headers and presence validation'
        include_context 'with swagger response example', 'v1/invoices/collection'

        context 'without filter parameters' do
          it_behaves_like 'expect specific HTTP status', :ok
          it_behaves_like 'validate response length', 20
          it_behaves_like 'the JSON schema located in', 'v1/invoices/collection'
        end

        context 'with filter parameters' do
          let(:'by_issued_at[from]') { 8.days.ago.to_date.to_s }
          let(:'by_issued_at[to]') { 6.days.ago.to_date.to_s }

          it_behaves_like 'expect specific HTTP status', :ok
          it_behaves_like 'validate response length', 7
          it_behaves_like 'the JSON schema located in', 'v1/invoices/collection'
        end
      end
    end
  end
end
