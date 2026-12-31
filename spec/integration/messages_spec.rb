require_relative '../spec_helper'

feature 'messages' do
  let(:user) { create(:user) }
  let(:open_order) { create(:order) }
  let(:group_order) { create(:group_order, order: open_order) }

  before do
    create(:order, state: 'finished')
    group_order
    login user
  end

  it 'sends a message to the members of an open order' do
    visit new_message_path(message: { order_id: open_order.id })
    expect(find_field('message_order_id').value).to eq open_order.id.to_s

    fill_in 'message_subject', with: 'Pickup'
    find('input[name="message[body]"]', visible: false).set('See you there')
    find('input[type=submit]').click

    expect(page).to have_css '.alert-success'
    expect(Message.last.recipients).to eq group_order.ordergroup.users
  end
end
