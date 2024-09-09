class Organizers::ClubsController < Organizers::BaseController
  before_action :set_club, only: %i[ show edit update destroy ]

  def index
    @clubs = Club.all
  end

  def show
  end

  def new
    @club = Club.new

    @page_title = "New Running Club"
  end

  def edit
  end

  def create
    @club = Club.new(club_params)

    respond_to do |format|
      if @club.save
        format.html { redirect_to organizers_club_url(@club), notice: "Club was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @club.update(club_params)
        format.html { redirect_to organizers_club_url(@club), notice: "Club was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @club.destroy

    respond_to do |format|
      format.html { redirect_to organizers_clubs_url, notice: "Club was successfully destroyed." }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_club
      @club = Club.friendly.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def club_params
      params.require(:club).permit(
        :name,
        :description,
        :rules,
        :default_lap_distance_in_meters,
        :slug, 
      )
    end
end
