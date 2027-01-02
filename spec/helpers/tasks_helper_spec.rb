require_relative '../spec_helper'

describe TasksHelper do
  describe '#task_assignments' do
    let(:accepted_user) { double(nick: 'anna') }
    let(:unaccepted_user) { double(nick: 'bert') }
    let(:task) do
      double(assignments: [
               double(user: accepted_user, accepted?: true),
               double(user: unaccepted_user, accepted?: false)
             ])
    end

    before do
      allow(helper).to receive(:show_user) { |user| user.nick }
    end

    it 'marks accepted assignments with a check and a text label' do
      result = helper.task_assignments(task)

      expect(result).to include('class="accepted"')
      expect(result).to include('anna')
      expect(result).to include('✓')
      expect(result).to include('(accepted)')
    end

    it 'marks assignments that are not accepted yet differently' do
      result = helper.task_assignments(task)

      expect(result).to include('class="unaccepted"')
      expect(result).to include('bert')
      expect(result).to include('?')
      expect(result).to include('(not yet accepted)')
    end

    it 'does not rely on colour alone to convey the state' do
      result = helper.task_assignments(task)

      # Both states carry a visible marker and screen-reader text, so they
      # stay distinguishable without red/green colour vision.
      expect(result.scan('aria-hidden="true"').size).to eq(2)
      expect(result.scan('class="sr-only"').size).to eq(2)
    end
  end
end
