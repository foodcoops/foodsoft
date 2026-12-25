require_relative '../spec_helper'

feature 'my profile page' do
  let(:user) { create(:user) }

  before { login user }

  describe 'my profile' do
    before { visit my_profile_path }

    it 'is accessible' do
      expect(page).to have_field 'user_first_name'
      expect(find_field('user_first_name').value).to eq user.first_name
    end

    it 'updates first name' do
      fill_in 'user_first_name', with: 'foo'
      click_button I18n.t('ui.save')
      expect(User.find(user.id).first_name).to eq 'foo'
      expect(page).to have_css '.alert-success'
    end

    it 'keeps changed settings when validation fails' do
      find_by_id('user_settings_attributes_profile_language').find('option[value="de"]').select_option
      check 'user_settings_attributes_profile_phone_is_public'
      uncheck 'user_settings_attributes_notify_upcoming_tasks'
      fill_in 'user_password', with: 'autofilled'
      click_button I18n.t('ui.save')

      expect(page).to have_css '.has-error'
      expect(find_by_id('user_settings_attributes_profile_language').value).to eq 'de'
      expect(page).to have_checked_field 'user_settings_attributes_profile_phone_is_public'
      expect(page).to have_unchecked_field 'user_settings_attributes_notify_upcoming_tasks'
      expect(User.find(user.id).settings.notify['upcoming_tasks']).to be true
    end
  end
end
