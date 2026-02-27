class MediaItem < ApplicationRecord
  belongs_to :user
  belongs_to :category, optional: true
  has_many :reviews, dependent: :destroy
  has_many :playlist_items, dependent: :destroy
  has_many :stream_sessions, dependent: :destroy
  
  enum status: { draft: 'draft', processing: 'processing', published: 'published', archived: 'archived' }
  
  # Validations
  validates :title, presence: true
  validates :user_id, presence: true
  
  before_save :generate_slug
  
  # Scopes
  scope :published, -> { where(status: 'published') }
  scope :draft, -> { where(status: 'draft') }
  scope :processing, -> { where(status: 'processing') }
  
  private
  
  def generate_slug
    if title.present? && (slug.blank? || title_changed?)
      self.slug = title.parameterize
    end
  end
end
