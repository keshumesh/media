class StreamSession < ApplicationRecord
  belongs_to :user
  belongs_to :media_item
  
  enum quality: { '144p': '144p', '360p': '360p', '720p': '720p', '1080p': '1080p', '4k': '4k' }, _prefix: :quality
  enum status: { watching: 'watching', paused: 'paused', completed: 'completed', abandoned: 'abandoned' }, _prefix: :status
  
  validates :user_id, presence: true
  validates :media_item_id, presence: true
  validates :status, presence: true
  validates :quality, presence: true
  
  scope :active, -> { where(status: ['watching', 'paused']).where('session_end IS NULL') }
  scope :completed, -> { where(status: 'completed') }
  scope :watched_by, ->(user) { where(user_id: user.id) }
  scope :recent, -> { order(session_start: :desc) }
  scope :by_device, ->(device) { where(device_type: device) }
  
  before_create :generate_session_uuid, :set_session_start
  
  def duration_seconds
    return nil if session_end.blank?
    (session_end - session_start).to_i
  end
  
  def duration_formatted
    return "In Progress" if session_end.blank?
    seconds = duration_seconds
    
    hours = seconds / 3600
    minutes = (seconds % 3600) / 60
    secs = seconds % 60
    
    if hours > 0
      "#{hours}h #{minutes}m #{secs}s"
    elsif minutes > 0
      "#{minutes}m #{secs}s"
    else
      "#{secs}s"
    end
  end
  
  def complete!
    update(status: :completed, session_end: Time.current)
  end
  
  def pause!
    update(status: :paused)
  end
  
  def resume!
    update(status: :watching)
  end
  
  def abandon!
    update(status: :abandoned, session_end: Time.current)
  end

  def active?
    status_watching? || status_paused?
  end

  def watching?
    status_watching?
  end

  def paused?
    status_paused?
  end
  
  private
  
  def generate_session_uuid
    self.session_uuid = SecureRandom.uuid if session_uuid.blank?
  end

  def set_session_start
    self.session_start = Time.current if session_start.blank?
  end
end
