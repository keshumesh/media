# app/models/user.rb
class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable, 
         :confirmable, :lockable, :timeoutable, :trackable  # Advanced features

  has_many :media_items, dependent: :destroy
  has_many :playlists, dependent: :destroy
  has_many :reviews, dependent: :destroy
  has_many :stream_sessions, dependent: :destroy

  enum role: { user: 0, creator: 1, moderator: 2, admin: 3 }, _prefix: :role

  # ✅ JSON SERIALIZATION - THIS FIXES YOUR ISSUE
  def as_json(options={})
    super(options).merge(
      role_value: role,
      role_name: role,
      is_admin: role_admin?,
      is_creator: role_creator?,
      can_upload: creator_or_higher?,
      can_moderate: moderator_or_higher?
    )
  end

  # Role helpers for Pundit
  def admin?
    role_admin?
  end

  def moderator_or_higher?
    role_moderator? || role_admin?
  end

  def creator_or_higher?
    role_creator? || role_moderator? || role_admin?
  end

  # Override Devise current_user for Pundit
  def self.from_omniauth(auth)  # Optional social login
    # Implementation if needed
  end

  def media_stats
    {
      total_uploads: media_items.count,
      total_views: media_items.sum(:total_views),
      avg_rating: media_items.average(:avg_rating)&.round(1) || 0,
      published: media_items.published.count,
      processing: media_items.processing.count,
      drafts: media_items.draft.count
    }
  end
end
