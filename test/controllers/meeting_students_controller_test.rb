require "test_helper"

class MeetingStudentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @meeting_student = meeting_students(:one)
  end

  test "should get index" do
    get meeting_students_url
    assert_response :success
  end

  test "should get new" do
    get new_meeting_student_url
    assert_response :success
  end

  test "should create meeting_student" do
    assert_difference("MeetingStudent.count") do
      post meeting_students_url, params: { meeting_student: { checkin_at: @meeting_student.checkin_at, checkout_at: @meeting_student.checkout_at, distance_in_meters: @meeting_student.distance_in_meters, laps_count: @meeting_student.laps_count, meeting_id: @meeting_student.meeting_id, student_id: @meeting_student.student_id } }
    end

    assert_redirected_to meeting_student_url(MeetingStudent.last)
  end

  test "should show meeting_student" do
    get meeting_student_url(@meeting_student)
    assert_response :success
  end

  test "should get edit" do
    get edit_meeting_student_url(@meeting_student)
    assert_response :success
  end

  test "should update meeting_student" do
    patch meeting_student_url(@meeting_student), params: { meeting_student: { checkin_at: @meeting_student.checkin_at, checkout_at: @meeting_student.checkout_at, distance_in_meters: @meeting_student.distance_in_meters, laps_count: @meeting_student.laps_count, meeting_id: @meeting_student.meeting_id, student_id: @meeting_student.student_id } }
    assert_redirected_to meeting_student_url(@meeting_student)
  end

  test "should destroy meeting_student" do
    assert_difference("MeetingStudent.count", -1) do
      delete meeting_student_url(@meeting_student)
    end

    assert_redirected_to meeting_students_url
  end
end
