class StreamSessionsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_media_item, only: [:start, :create]
  before_action :set_stream_session, only: [:update_status, :show, :destroy]

  # GET /stream_sessions - User's streaming history
  def index
    @active_streams = current_user.stream_sessions.active.recent.paginate(page: params[:page], per_page: 10)
    @completed_streams = current_user.stream_sessions.completed.recent.paginate(page: params[:completed_page], per_page: 10)
  end

  # GET /media_items/:media_item_id/stream_sessions/start - Start new stream
  def start
    @stream_session = @media_item.stream_sessions.new
    @stream_session.user = current_user
  end

  # POST /media_items/:media_item_id/stream_sessions - Create stream session
  def create
    @stream_session = @media_item.stream_sessions.new(stream_session_params)
    @stream_session.user = current_user
    @stream_session.ip_address = request.remote_ip
    @stream_session.device_type = request.user_agent&.include?('Mobile') ? 'Mobile' : 'Desktop'
    @stream_session.platform = request.user_agent
    
    if @stream_session.save
      redirect_to media_item_path(@media_item), notice: 'Streaming started.'
    else
      render :start
    end
  end

  # GET /stream_sessions/:id - View session details
  def show
    @media_item = @stream_session.media_item
  end

  # PATCH /stream_sessions/:id/update_status - Update stream status
  def update_status
    status = params[:status]
    message = nil
    
    Rails.logger.info "=== UPDATE_STATUS DEBUG ==="
    Rails.logger.info "Session ID: #{@stream_session.id}"
    Rails.logger.info "Current status: #{@stream_session.status}"
    Rails.logger.info "Params status: #{status}"
    Rails.logger.info "Params: #{params.inspect}"
    
    case status
    when 'pause'
      @stream_session.pause!
      message = 'Stream paused.'
    when 'resume'
      @stream_session.resume!
      message = 'Stream resumed.'
    when 'complete'
      @stream_session.complete!
      message = 'Stream completed.'
    when 'abandon'
      @stream_session.abandon!
      message = 'Stream abandoned.'
    else
      message = "Invalid status: #{status}"
    end
    
    @stream_session.reload
    Rails.logger.info "New status: #{@stream_session.status}"
    Rails.logger.info "=== END DEBUG ==="
    
    respond_to do |format|
      format.json { render json: { status: 'ok', message: message, session: @stream_session } }
      format.html { redirect_to stream_sessions_path, notice: message }
    end
  end

  # DELETE /stream_sessions/:id
  def destroy
    @stream_session.abandon!
    redirect_to stream_sessions_path, notice: 'Stream ended.'
  end

  private

  def set_media_item
    @media_item = MediaItem.find(params[:media_item_id])
  end

  def set_stream_session
    @stream_session = StreamSession.find(params[:id])
    authorize_user!
  end

  def authorize_user!
    redirect_to stream_sessions_path, notice: 'Not authorized' unless @stream_session.user == current_user
  end

  def stream_session_params
    params.require(:stream_session).permit(:quality, :device_type, :platform)
  end
end
