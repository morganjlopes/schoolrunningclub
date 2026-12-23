require "test_helper"

class OrganizerAccessTest < ActionDispatch::IntegrationTest
  ORGANIZER_ROUTES = Rails.application.routes.routes.select { |route| route.defaults[:controller].to_s.start_with?("organizers/") }

  setup do
    @club    = clubs(:one)
    @meeting = meetings(:one)
  end

  test "the route list covers every organizer controller" do
    controllers = Rails.root.glob("app/controllers/organizers/*_controller.rb").map { |file| "organizers/#{file.basename("_controller.rb")}" }

    assert_equal (controllers - ["organizers/base"]).sort, ORGANIZER_ROUTES.map { |route| route.defaults[:controller] }.uniq.sort
  end

  ORGANIZER_ROUTES.each do |route|
    verb   = route.verb.downcase
    path   = route.path.spec.to_s.delete_suffix("(.:format)").gsub(/:\w+/, "1")
    action = route.defaults.values_at(:controller, :action).join("#")

    test "signed out, #{verb} #{path} (#{action}) goes to sign in" do
      process verb, path

      assert_redirected_to new_user_session_path
    end

    test "signed in as a parent, #{verb} #{path} (#{action}) is refused" do
      sign_in users(:one)
      process verb, path

      assert_response :forbidden
    end
  end

  test "organizers reach clubs, students and meetings" do
    sign_in create_user(email: "organizer@example.com", is_admin: true)

    [
      organizers_clubs_path,
      organizers_club_path(@club),
      organizers_club_students_path(@club),
      organizers_club_meetings_path(@club),
      organizers_club_meeting_path(@club, @meeting)
    ].each do |path|
      get path

      assert_response :success, path
      assert_select "form[action=?]", destroy_user_session_path
    end
  end

  test "organizers can check a student in" do
    sign_in create_user(email: "organizer@example.com", is_admin: true)
    student = @club.students.create!(first_name: "Kai", last_name: "Sample", grade: "3rd", tshirt_size: "Youth Small")

    assert_difference "MeetingStudent.count", 1 do
      post organizers_meeting_students_path, params: { meeting_student: { meeting_id: @meeting.id, student_id: student.id } }
    end
  end

  test "signing up gives no organizer access" do
    post user_registration_path, params: { user: { email: "new@example.com", password: "made up password", password_confirmation: "made up password", is_admin: true } }
    assert_not User.find_by!(email: "new@example.com").is_admin?

    get organizers_clubs_path
    assert_response :forbidden
  end

  test "an organizer signs in, returns to the page they asked for, and signs out" do
    create_user(email: "organizer@example.com", is_admin: true)

    get organizers_club_students_path(@club)
    assert_redirected_to new_user_session_path

    post user_session_path, params: { user: { email: "organizer@example.com", password: "made up password" } }
    assert_redirected_to organizers_club_students_path(@club)

    delete destroy_user_session_path
    get organizers_clubs_path
    assert_redirected_to new_user_session_path
  end

  test "granting access replaces the password and returns a working token" do
    user  = create_user(email: "person@example.com")
    token = user.grant_organizer_access!

    assert user.reload.is_admin?
    assert_not user.valid_password?("made up password")
    assert_equal user, User.with_reset_password_token(token)

    user.revoke_organizer_access!
    assert_empty User.organizers
  end
end
