class ChatRoom < ApplicationRecord
  belongs_to :created_by, class_name: "User"
  has_many :chat_room_memberships, dependent: :destroy
  has_many :users, through: :chat_room_memberships
  has_many :chat_messages, dependent: :destroy

  validates :name, presence: true

  def add_member(user)
    chat_room_memberships.find_or_create_by!(user: user)
  end
end
