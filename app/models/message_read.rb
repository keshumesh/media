class MessageRead < ApplicationRecord
  belongs_to :chat_message
  belongs_to :user

  validates :read_at, presence: true
end
