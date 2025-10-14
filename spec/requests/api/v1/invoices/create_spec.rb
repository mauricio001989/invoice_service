require 'swagger_helper'

RSpec.describe 'POST #Create', openapi_spec: 'api/v1/invoices/swagger.json', type: :request do
  path '/api/v1/invoices' do
    let(:payload) { build(:invoice) }

    post 'Create invoice' do
      tags 'Invoices'

      before { allow(Sdk::Customer).to receive(:find).and_return(true) }

      include_context 'with swagger request example', 'v1/invoices/request_create'

      response '200', 'ok' do
        include_context 'with swagger response example', 'v1/invoices/response'

        it_behaves_like 'expect specific HTTP status', :ok
        it_behaves_like 'increase records created', Invoice, 1
        it_behaves_like 'the JSON schema located in', 'v1/invoices/response'
      end
    end
  end
end
