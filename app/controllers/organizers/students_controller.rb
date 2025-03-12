class Organizers::StudentsController < Organizers::BaseController
  before_action :set_club
  before_action :set_student, only: %i[ show edit update destroy ]

  def index
    @students = @club.students.all
  end

  def show
  end

  def new
    @student = @club.students.new
  end

  def edit
  end

  def create
    @student = @club.students.new(student_params)

    respond_to do |format|
      if @student.save
        format.html { redirect_to organizers_club_students_url(@student.club), notice: "Student was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @student.update(student_params)
        format.html { redirect_to organizers_club_students_url(@student.club), notice: "Student was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @student.destroy

    respond_to do |format|
      format.html { redirect_to students_url, notice: "Student was successfully destroyed." }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_student
      @student = Student.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def student_params
      params.require(:student).permit(
        :first_name,
        :last_name,
        :grade,
        :tshirt_size,
        :total_distance_in_meters,
      )
    end
end
