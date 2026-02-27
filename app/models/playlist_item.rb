class PlaylistItem < ApplicationRecord
  belongs_to :playlist
  belongs_to :media_item
  
  validates :playlist_id, presence: true
  validates :media_item_id, presence: true, uniqueness: { scope: :playlist_id, message: "can only be added once per playlist" }
  validates :position, presence: true
  
  scope :ordered, -> { order(position: :asc) }
  
  before_validation :set_position
  
  private
  
  def set_position
    if position.blank?
      self.position = playlist.playlist_items.maximum(:position).to_i + 1
    end
  end
end
