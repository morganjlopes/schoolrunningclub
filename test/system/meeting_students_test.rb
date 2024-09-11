require "application_system_test_case"

class MeetingStudentsTest < ApplicationSystemTestCase
  setup do
    @meeting_student = meeting_students(:one)
  end

  test "visiting the index" do
    visit meeting_students_url
    assert_selector "h1", text: "Meeting students"
  end

  test "should create meeting student" do
    visit meeting_students_url
    click_on "New meeting student"

    fill_in "Checkin at", with: @meeting_student.checkin_at
    fill_in "Checkout at", with: @meeting_student.checkout_at
    fill_in "Distance in meters", with: @meeting_student.distance_in_meters
    fill_in "Laps count", with: @meeting_student.laps_count
    fill_in "Meeting", with: @meeting_student.meeting_id
    fill_in "Student", with: @meeting_student.student_id
    click_on "Create Meeting student"

    assert_text "Meeting student was successfully created"
    click_on "Back"
  end

  test "should update Meeting student" do
    visit meeting_student_url(@meeting_student)
    click_on "Edit this meeting student", match: :first

    fill_in "Checkin at", with: @meeting_student.checkin_at
    fill_in "Checkout at", with: @meeting_student.checkout_at
    fill_in "Distance in meters", with: @meeting_student.distance_in_meters
    fill_in "Laps count", with: @meeting_student.laps_count
    fill_in "Meeting", with: @meeting_student.meeting_id
    fill_in "Student", with: @meeting_student.student_id
    click_on "Update Meeting student"

    assert_text "Meeting student was successfully updated"
    click_on "Back"
  end

  test "should destroy Meeting student" do
    visit meeting_student_url(@meeting_student)
    click_on "Destroy this meeting student", match: :first

    assert_text "Meeting student was successfully destroyed"
  end
end
