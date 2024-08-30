class Public::StudentsController < ApplicationController
  before_action :set_club
  before_action :set_student, only: %i[ confirmation ]

  def new
    if params[:sibling_id].present?
      @sibling = @club.students.friendly.find(params[:sibling_id])
    end
    @student = @club.students.new(
      guardian_email:      @sibling&.user&.email,
      guardian_first_name: @sibling&.user&.first_name,
      guardian_last_name:  @sibling&.user&.last_name,
      guardian_phone:      @sibling&.user&.phone,
    )
    @student.build_user
  end

  def confirmation
    @student = @club.students.friendly.find(params[:id])
  end

  def create
    @student = @club.students.new(student_params)

    respond_to do |format|
      if @student.save
        format.html { redirect_to confirmation_club_student_url(@student.club, @student), notice: "Student was successfully created." }
        format.json { render :show, status: :created, location: @student }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @student.errors, status: :unprocessable_entity }
      end
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_student
      @student = Student.friendly.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def student_params
      params.require(:student).permit(
        :first_name,
        :last_name,
        :grade,
        :total_distance_in_meters,
        :slug,
        :guardian_first_name,
        :guardian_last_name,
        :guardian_phone,
        :guardian_email,
      )
    end
end
