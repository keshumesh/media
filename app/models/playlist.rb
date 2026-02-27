class Playlist < ApplicationRecord
  belongs_to :user
  has_many :playlist_items, dependent: :destroy
  has_many :media_items, through: :playlist_items
  
  enum visibility: { public: 'public', unlisted: 'unlisted', private: 'private' }, _prefix: :visibility
  
  validates :name, presence: true
  validates :user_id, presence: true
  
  before_save :generate_slug
  
  scope :public_playlists, -> { where(visibility: 'public') }
  scope :by_user, ->(user) { where(user_id: user.id) }
  
  private
  
  def generate_slug
    if name.present? && (slug.blank? || name_changed?)
      self.slug = name.parameterize
    end
  end
end
