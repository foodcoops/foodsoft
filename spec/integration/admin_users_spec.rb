require_relative '../spec_helper'

feature 'Admin users' do
  let(:admin) { create(:admin) }
  let(:user) { create(:user) }

  before do
    Messagegroup.create!(name: 'General')
    login admin
  end

  it 'renders the message groups link as a horizontal form control' do
    visit edit_admin_user_path(id: user.id)

    expect(page).to have_css(
      '.form-group > .col-sm-offset-3.col-sm-9 a',
      text: I18n.t('shared.user_form_fields.messagegroups')
    )
  end
end
