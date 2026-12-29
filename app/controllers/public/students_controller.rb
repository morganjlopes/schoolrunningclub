class Public::StudentsController < ApplicationController
  before_action :set_club
  before_action :set_sibling, only: %i[ new create ]

  def new
    @student = @club.students.new
    @student.build_user()
  end

  def confirmation
    @student = registered_student(params[:id])

    redirect_to club_url(@club), alert: "That page is only available right after signing up, in the same browser." if @student.nil?
  end

  def create
    @student = @club.students.new(student_params)
    @student.user = @sibling.user if @sibling

    respond_to do |format|
      if @student.save
        remember_registration(@student)

        format.html { redirect_to confirmation_club_student_url(@student.club, @student), notice: "Student was successfully created." }
        format.json { render :show, status: :created, location: @student }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @student.errors, status: :unprocessable_entity }
      end
    end
  end

  private
    def set_sibling
      @sibling = registered_student(params[:sibling_id]) if params[:sibling_id].present?
    end

    # Only the browser that registered a student may see their details.
    def registered_student(slug)
      @club.students.where(id: session[:registered_student_ids]).friendly.find(slug)
    rescue ActiveRecord::RecordNotFound
      nil
    end

    def remember_registration(student)
      session[:registered_student_ids] = [*session[:registered_student_ids], student.id].last(20)
    end

    # The guardian comes from the form or a remembered sibling, never from an id in the request.
    def student_params
      params.require(:student).permit(
        :first_name,
        :last_name,
        :grade,
        :total_distance_in_meters,
        :slug,
        :tshirt_size,
        :guardian_first_name,
        :guardian_last_name,
        :guardian_phone,
        :guardian_email,
        :guardian_tshirt_size,
        user_attributes: [
          :first_name,
          :last_name,
          :email,
          :phone,
          :tshirt_size,
          :can_volunteer
        ]
      )
    end
end
