class ChatMessage < ApplicationRecord
  belongs_to :chat_room
  belongs_to :user
  has_many :message_reads, dependent: :destroy
  has_one_attached :attachment

  validates :content, presence: true, unless: -> { attachment.attached? }

  after_create_commit :broadcast_message

  def read_by?(user)
    message_reads.exists?(user: user)
  end

  private

  def broadcast_message
    html = ApplicationController.renderer.render(
      partial: "chat_messages/message",
      locals: { message: self, viewer: nil }
    )

    ActionCable.server.broadcast(
      "chat_room_#{chat_room_id}",
      { type: "message", message_id: id, html: html }
    )
  end
end
