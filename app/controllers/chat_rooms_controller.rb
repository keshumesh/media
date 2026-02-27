class ChatRoomsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_chat_room, only: [:show]

  def index
    authorize ChatRoom
    @chat_rooms = ChatRoom.order(:name)
  end

  def show
    authorize @chat_room
    @chat_room.add_member(current_user)

    @chat_messages = @chat_room.chat_messages
                              .includes(:user, :message_reads, attachment_attachment: :blob)
                              .order(:created_at)
    @new_message = ChatMessage.new

    mark_messages_read
  end

  def new
    @chat_room = ChatRoom.new
    authorize @chat_room
  end

  def create
    @chat_room = ChatRoom.new(chat_room_params)
    @chat_room.created_by = current_user
    authorize @chat_room

    if @chat_room.save
      @chat_room.add_member(current_user)
      redirect_to @chat_room, notice: "Chat room created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_chat_room
    @chat_room = ChatRoom.find(params[:id])
  end

  def chat_room_params
    params.require(:chat_room).permit(:name)
  end

  def mark_messages_read
    @chat_room.chat_messages.where.not(user_id: current_user.id).find_each do |message|
      MessageRead.find_or_create_by!(chat_message: message, user: current_user) do |read|
        read.read_at = Time.current
      end
    end
  end
end
