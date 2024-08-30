require "test_helper"

class StudentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @student = students(:one)
  end

  test "should get index" do
    get students_url
    assert_response :success
  end

  test "should get new" do
    get new_student_url
    assert_response :success
  end

  test "should create student" do
    assert_difference("Student.count") do
      post students_url, params: { student: { ahoy_visit_id: @student.ahoy_visit_id, club_id: @student.club_id, first_name: @student.first_name, grade: @student.grade, last_name: @student.last_name, slug: @student.slug, total_distance_in_meters: @student.total_distance_in_meters, user_id: @student.user_id, uuid: @student.uuid } }
    end

    assert_redirected_to student_url(Student.last)
  end

  test "should show student" do
    get student_url(@student)
    assert_response :success
  end

  test "should get edit" do
    get edit_student_url(@student)
    assert_response :success
  end

  test "should update student" do
    patch student_url(@student), params: { student: { ahoy_visit_id: @student.ahoy_visit_id, club_id: @student.club_id, first_name: @student.first_name, grade: @student.grade, last_name: @student.last_name, slug: @student.slug, total_distance_in_meters: @student.total_distance_in_meters, user_id: @student.user_id, uuid: @student.uuid } }
    assert_redirected_to student_url(@student)
  end

  test "should destroy student" do
    assert_difference("Student.count", -1) do
      delete student_url(@student)
    end

    assert_redirected_to students_url
  end
end
