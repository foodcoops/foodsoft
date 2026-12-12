module MessagesHelper
  def format_subject(message, length)
    if message.subject.length > length
      subject = truncate(message.subject, length: length)
      body = ''
    else
      subject = message.subject
      body = truncate(message.body.to_plain_text, length: length - subject.length)
    end
    "<b>#{link_to(h(subject), message)}</b> <span style='color:grey'>#{h(body)}</span>".html_safe
  end

  def link_to_new_message(options = {})
    messages_params = options[:message_params] || nil
    link_text = content_tag :i, nil, class: 'fa fa-envelope'
    link_text << " #{options[:text]}" if options[:text].present?
    link_to(link_text.html_safe, new_message_path(message: messages_params), class: 'btn btn-default',
                                                                             title: I18n.t('helpers.submit.message.create'))
  end

  # Address of the current message list including search and paging, so it can be shown in the
  # browser's address bar after a list was updated via javascript (for reload and back button).
  def current_list_path
    path = url_for(only_path: true, format: nil)
    query = request.query_parameters.except('_').compact_blank
    query.empty? ? path : "#{path}?#{query.to_query}"
  end
end
