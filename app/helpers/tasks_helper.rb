module TasksHelper
  def task_assignments(task)
    task.assignments.map do |ass|
      state = ass.accepted? ? 'accepted' : 'unaccepted'
      label = I18n.t("helpers.tasks.#{state}")
      # The state must not be conveyed by the name's colour alone, so that
      # it stays distinguishable for people with a red-green deficiency,
      # in greyscale and for screen readers.
      marker = content_tag :span, (ass.accepted? ? '✓' : '?'), 'aria-hidden': true
      state_text = content_tag :span, "(#{label})", class: 'sr-only'
      content_tag :span, safe_join([show_user(ass.user), ' ', marker, state_text]),
                  class: state, title: label
    end.join(', ').html_safe
  end

  # generate colored number of still required users
  def highlighted_required_users(task)
    return if task.enough_users_assigned?

    content_tag :span, task.still_required_users, class: 'badge badge-important',
                                                  title: I18n.t('helpers.tasks.required_users', count: task.still_required_users)
  end

  def task_title(task)
    I18n.t('helpers.tasks.task_title', name: task.name, duration: task.duration)
  end
end
