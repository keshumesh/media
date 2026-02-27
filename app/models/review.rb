class Review < ApplicationRecord
  belongs_to :user
  belongs_to :media_item
  belongs_to :moderator, class_name: 'User', optional: true
  
  validates :rating, presence: true, inclusion: { in: 1..5 }
  validates :title, presence: true, length: { minimum: 3, maximum: 100 }
  validates :body, length: { maximum: 5000 }, allow_blank: true
  validates :user_id, presence: true
  validates :media_item_id, presence: true
  validates :user_id, uniqueness: { scope: :media_item_id, message: "can only review a media item once" }
  
  scope :published, -> { where(is_moderated: false) }
  scope :moderated, -> { where(is_moderated: true) }
  scope :by_rating, ->(rating) { where(rating: rating) }
  
  def mark_moderated(moderator)
    update(is_moderated: true, moderated_at: Time.current, moderator_id: moderator.id)
  end
end
