class Category < ApplicationRecord
  has_many :media_items, dependent: :nullify
  
  validates :name, presence: true, uniqueness: true
  
  before_save :generate_slug
  
  private
  
  def generate_slug
    if name.present? && (slug.blank? || name_changed?)
      self.slug = name.parameterize
    end
  end
end
