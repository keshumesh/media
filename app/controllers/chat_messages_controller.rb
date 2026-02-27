class ChatMessagesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_chat_room
  before_action :set_message, only: [:read]

  def create
    @message = @chat_room.chat_messages.new(chat_message_params)
    @message.user = current_user
    authorize @message

    if @message.save
      redirect_to @chat_room
    else
      flash[:alert] = "Message could not be sent."
      redirect_to @chat_room
    end
  end

  def read
    authorize @message, :read?

    MessageRead.find_or_create_by!(chat_message: @message, user: current_user) do |read|
      read.read_at = Time.current
    end

    head :ok
  end

  private

  def set_chat_room
    @chat_room = ChatRoom.find(params[:chat_room_id])
  end

  def set_message
    @message = @chat_room.chat_messages.find(params[:id])
  end

  def chat_message_params
    params.require(:chat_message).permit(:content, :attachment)
  end
end
