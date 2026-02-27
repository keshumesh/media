class ChatRoomChannel < ApplicationCable::Channel
  def subscribed
    room_id = params[:room_id]
    stream_from "chat_room_#{room_id}"
  end

  def typing(data)
    room_id = data["room_id"]
    user_name = data["user_name"]

    ActionCable.server.broadcast(
      "chat_room_#{room_id}",
      { type: "typing", user_name: user_name }
    )
  end
end
