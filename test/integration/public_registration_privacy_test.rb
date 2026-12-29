require "test_helper"

class PublicRegistrationPrivacyTest < ActionDispatch::IntegrationTest
  setup do
    @club    = clubs(:one)
    @student = students(:one)
  end

  def register(first_name: "Nalu", **extra)
    post club_students_path(@club), params: {
      student: {
        first_name: first_name,
        last_name: "Sample",
        grade: "3rd",
        tshirt_size: "Youth Medium",
        user_attributes: { first_name: "Pat", last_name: "Sample", email: "pat@example.com" }
      }
    }.deep_merge(extra)
  end

  test "public pages need no account" do
    [club_path(@club), new_club_student_path(@club), pages_about_path, pages_contact_path].each do |path|
      get path

      assert_response :success, path
    end
  end

  test "a parent registers without an account and sees the confirmation" do
    assert_difference ["Student.count", "User.count"], 1 do
      register
    end

    follow_redirect!
    assert_response :success
    assert_match "pat@example.com", response.body
  end

  test "a guessed confirmation address shows nothing" do
    register
    student = Student.last
    reset!

    [students(:one), student].flat_map { |record| [record.slug, record.id] }.push("nobody-here-3rd").each do |guess|
      get confirmation_club_student_path(@club, guess)

      assert_redirected_to club_path(@club)
      assert_no_match(/pat@example.com|one@example.com/, response.body)
    end
  end

  test "registering one student does not reveal another" do
    register
    get confirmation_club_student_path(@club, @student)

    assert_redirected_to club_path(@club)
  end

  test "a guessed sibling is ignored" do
    get new_club_student_path(@club, sibling_id: @student.slug)

    assert_response :success
    assert_select "input[name=sibling_id]", count: 0
    assert_no_match @student.first_name, css_select("form").to_s

    register(sibling_id: @student.slug)
    assert_not_equal @student.user, Student.last.user
  end

  test "a parent adds a second student with the same guardian" do
    register
    first = Student.last

    get new_club_student_path(@club, sibling_id: first)
    assert_select "input[name=sibling_id][value=?]", first.slug

    assert_difference "Student.count", 1 do
      assert_no_difference "User.count" do
        post club_students_path(@club), params: { sibling_id: first.slug, student: { first_name: "Kai", last_name: "Sample", grade: "5th", tshirt_size: "Youth Large" } }
      end
    end
    assert_equal first.user, Student.last.user

    follow_redirect!
    assert_response :success
  end

  test "registration ignores account ids in the request" do
    guardian = users(:one)
    register(student: { user_id: guardian.id, user_attributes: { id: guardian.id, email: "other@example.com" } })

    assert_equal "one@example.com", guardian.reload.email
    assert_not_equal guardian, Student.last.user
  end
end
