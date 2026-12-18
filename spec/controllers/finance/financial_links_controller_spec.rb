# frozen_string_literal: true

require 'spec_helper'

describe Finance::FinancialLinksController do
  let(:user) { create(:user, :role_finance) }
  let(:financial_link) { FinancialLink.create! }
  let(:financial_transaction_type) { create(:financial_transaction_type) }

  before { login user }

  describe 'POST create_financial_transaction' do
    let(:params) do
      {
        id: financial_link.id,
        financial_transaction: {
          financial_transaction_type_id: financial_transaction_type.id,
          ordergroup_id: ordergroup_id,
          amount: '12.34',
          note: 'Bank transfer correction'
        }
      }
    end

    context 'without an ordergroup' do
      let(:ordergroup_id) { '' }

      it 'creates a foodcoop transaction linked to the financial link' do
        expect do
          post_with_defaults :create_financial_transaction, params: params
        end.to change(FinancialTransaction, :count).by(1)

        financial_transaction = FinancialTransaction.last
        expect(financial_transaction.ordergroup).to be_nil
        expect(financial_transaction.user).to eq(user)
        expect(financial_transaction.amount).to eq(12.34)
        expect(financial_transaction.note).to eq('Bank transfer correction')
        expect(financial_transaction.financial_transaction_type).to eq(financial_transaction_type)
        expect(financial_transaction.financial_link).to eq(financial_link)
        expect(response).to redirect_to(finance_link_url(financial_link))
        expect(flash[:notice]).to eq(I18n.t('finance.financial_links.create_financial_transaction.notice'))
      end
    end

    context 'with an ordergroup' do
      let(:ordergroup) { create(:ordergroup) }
      let(:ordergroup_id) { ordergroup.id }

      it 'creates the transaction and updates the ordergroup account balance' do
        expect do
          post_with_defaults :create_financial_transaction, params: params
        end.to change { ordergroup.reload.account_balance }.by(12.34)

        financial_transaction = FinancialTransaction.last
        expect(financial_transaction.ordergroup).to eq(ordergroup)
        expect(financial_transaction.financial_link).to eq(financial_link)
        expect(response).to redirect_to(finance_link_url(financial_link))
      end
    end
  end
end
