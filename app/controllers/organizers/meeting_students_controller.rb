class Organizers::MeetingStudentsController < Organizers::BaseController
  before_action :set_meeting_student, only: %i[ show edit update destroy ]

  def index
    @meeting_students = MeetingStudent.all
  end

  def show
  end

  # GET /meeting_students/new
  def new
    @meeting_student = MeetingStudent.new
  end

  # GET /meeting_students/1/edit
  def edit
  end

  def create
    @meeting_student            = MeetingStudent.new(meeting_student_params)
    @meeting_student.checkin_at = Time.zone.now

    respond_to do |format|
      if @meeting_student.save
        format.html { redirect_to organizers_club_meeting_url(@meeting_student.meeting.club, @meeting_student.meeting), notice: "#{@meeting_student.student.alias} is checked in." }
      else
        format.html { redirect_to organizers_club_meeting_url(@meeting_student.meeting.club, @meeting_student.meeting), alert: "#{@meeting_student.student.alias} is already checked in." }
      end
    end
  end

  def update
    respond_to do |format|
      if @meeting_student.update(meeting_student_params)
        format.html { redirect_to organizers_club_meeting_url(@meeting_student.meeting.club, @meeting_student.meeting), notice: "#{@meeting_student.student.alias} is checked out (with #{@meeting_student.laps_count})." }
      else
        format.html { redirect_to organizers_club_meeting_url(@meeting_student.meeting.club, @meeting_student.meeting), alert: "Wait! Something went wrong. #{@meeting_student.student.alias} didn't save." }
      end
    end
  end

  def destroy
    @meeting_student.destroy

    respond_to do |format|
      format.html { redirect_to meeting_students_url, notice: "Meeting student was successfully destroyed." }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_meeting_student
      @meeting_student = MeetingStudent.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def meeting_student_params
      params.require(:meeting_student).permit(
        :meeting_id,
        :student_id,
        :checkin_at, 
        :checkout_at,
        :laps_count,
        :distance_in_meters
      )
    end
end
