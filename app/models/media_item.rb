class MediaItem < ApplicationRecord
  belongs_to :user
  
  enum status: { draft: 'draft', processing: 'processing', published: 'published', archived: 'archived' }
  
  scope :published, -> { where(status: 'published') }

  scope :published, -> { where(status: 'published') }
  scope :draft, -> { where(status: 'draft') }
  scope :processing, -> { where(status: 'processing') }
end
