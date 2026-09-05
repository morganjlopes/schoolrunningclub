require "test_helper"

class StudentRegistrationTest < ActionDispatch::IntegrationTest
  setup do
    @club = clubs(:one)
  end

  def registration_params(first_name:, email:, grade: "3rd")
    { student: {
        first_name: first_name,
        last_name: "Kealoha",
        grade: grade,
        tshirt_size: "Youth Medium",
        user_attributes: {
          first_name: "Pat",
          last_name: "Kealoha",
          email: email,
          phone: "808-555-1212",
          tshirt_size: "Adult Large",
          can_volunteer: "true"
        }
      } }
  end

  test "registers a student and creates the guardian" do
    assert_difference ["Student.count", "User.count"], 1 do
      post club_students_url(@club), params: registration_params(first_name: "Nalu", email: "pat@example.com")
    end

    student = Student.last
    assert_redirected_to confirmation_club_student_url(@club, student)
    assert_equal "pat@example.com", student.user.email
  end

  # A guardian who retypes their email with different capitalization or a stray space
  # must be matched to their existing account, not rejected as a duplicate.
  ["pat@example.com", "Pat@Example.com", "PAT@EXAMPLE.COM", " pat@example.com "].each do |variant|
    test "second child is registered when the guardian enters #{variant.inspect}" do
      post club_students_url(@club), params: registration_params(first_name: "Nalu", email: "pat@example.com")
      guardian = Student.last.user

      assert_difference "Student.count", 1 do
        assert_no_difference "User.count" do
          post club_students_url(@club), params: registration_params(first_name: "Kai", email: variant, grade: "5th")
        end
      end

      assert_redirected_to confirmation_club_student_url(@club, Student.last)
      assert_equal guardian, Student.last.user
    end
  end

  test "a failed registration explains itself next to the submit button" do
    assert_no_difference "Student.count" do
      post club_students_url(@club), params: registration_params(first_name: "Nalu", email: "not-an-email")
    end

    assert_response :unprocessable_entity
    footer = css_select(".card-footer").first.to_s
    assert_match "We couldn't finish this registration.", footer
    assert_match "Parent/guardian email is invalid", footer
  end
end
