class MessageThreadsController < ApplicationController
  before_action -> { require_plugin_enabled FoodsoftMessages }

  def index
    @groups = Group.order(:name)
    @message_threads = readable_message_threads
  end

  def show
    @group = Group.find_by_id(params[:id])
    @message_threads = readable_message_threads.where(group: @group).page(params[:page]).per(@per_page).order(created_at: :desc)
  end

  private

  def readable_message_threads
    message_threads = Message.readable_for(current_user).threads
    return message_threads if params[:query].blank?

    message_threads.where(id: Message.thread_ids_matching(params[:query], current_user))
  end
end
