require 'swagger_helper'

RSpec.describe 'GET #Show', openapi_spec: 'api/v1/invoices/swagger.json', type: :request do
  path '/api/v1/invoices/{id}' do
    let(:invoices) { create_list(:invoice, 3) }
    let(:id) { invoices.last.id }

    get 'Show invoice' do
      tags 'Invoices'

      parameter name: :id, in: :path, type: :string

      response '200', 'ok' do
        include_context 'with swagger response example', 'v1/invoices/response'

        it_behaves_like 'expect specific HTTP status', :ok
        it_behaves_like 'validate response attribute', 'id', -> { id }
        it_behaves_like 'the JSON schema located in', 'v1/invoices/response'
      end

      response '404', 'not_found' do
        include_context 'with swagger response example', 'v1/error'

        let(:id) { -1 }

        context 'when invoice does not exist' do
          it_behaves_like 'expect specific HTTP status', :not_found
          it_behaves_like 'the JSON schema located in', 'v1/error'
        end
      end
    end
  end
end
