class Organizers::MeetingsController < Organizers::BaseController
  before_action :set_club
  before_action :set_meeting, only: %i[ show report edit update destroy mark_as_complete ]

  def index
    @meetings = @club.meetings.all
  end

  def show
    @students = @meeting.club.students
    @students = params[:grade].present? ? @students.where(grade: params[:grade]) : @students
  end

  def report
    @students = @meeting.club.students
    @meeting_students = @meeting.meeting_students
  end

  def new
    @meeting    = @club.meetings.new(
      lap_distance_in_meters: @club.default_lap_distance_in_meters || 300,
    )
    @page_title = "New Meeting"
  end

  def mark_as_complete
    @meeting.mark_as_complete!

    respond_to do |format|
      format.html { redirect_to organizers_club_meeting_url(@meeting.club, @meeting), notice: "Meeting was successfully marked as complete." }
    end
  end

  def edit
    @page_title = "Edit Meeting : #{ @meeting.name }"
  end

  def create
    @meeting = @club.meetings.new(meeting_params)

    respond_to do |format|
      if @meeting.save
        format.html { redirect_to organizers_club_meeting_url(@meeting.club, @meeting), notice: "Meeting was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @meeting.update(meeting_params)
        format.html { redirect_to organizers_club_meeting_url(@meeting.club, @meeting), notice: "Meeting was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @meeting.destroy

    respond_to do |format|
      format.html { redirect_to organizers_club_meetings_url, notice: "Meeting was successfully destroyed." }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_meeting
      @meeting = Meeting.friendly.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def meeting_params
      params.require(:meeting).permit(
        :club_id,
        :start_at, 
        :lap_distance_in_meters,
        :slug,
      )
    end
end
