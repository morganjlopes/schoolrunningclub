require "application_system_test_case"

class StudentsTest < ApplicationSystemTestCase
  setup do
    @student = students(:one)
  end

  test "visiting the index" do
    visit students_url
    assert_selector "h1", text: "Students"
  end

  test "should create student" do
    visit students_url
    click_on "New student"

    fill_in "Ahoy visit", with: @student.ahoy_visit_id
    fill_in "Club", with: @student.club_id
    fill_in "First name", with: @student.first_name
    fill_in "Grade", with: @student.grade
    fill_in "Last name", with: @student.last_name
    fill_in "Slug", with: @student.slug
    fill_in "Total distance in meters", with: @student.total_distance_in_meters
    fill_in "User", with: @student.user_id
    fill_in "Uuid", with: @student.uuid
    click_on "Create Student"

    assert_text "Student was successfully created"
    click_on "Back"
  end

  test "should update Student" do
    visit student_url(@student)
    click_on "Edit this student", match: :first

    fill_in "Ahoy visit", with: @student.ahoy_visit_id
    fill_in "Club", with: @student.club_id
    fill_in "First name", with: @student.first_name
    fill_in "Grade", with: @student.grade
    fill_in "Last name", with: @student.last_name
    fill_in "Slug", with: @student.slug
    fill_in "Total distance in meters", with: @student.total_distance_in_meters
    fill_in "User", with: @student.user_id
    fill_in "Uuid", with: @student.uuid
    click_on "Update Student"

    assert_text "Student was successfully updated"
    click_on "Back"
  end

  test "should destroy Student" do
    visit student_url(@student)
    click_on "Destroy this student", match: :first

    assert_text "Student was successfully destroyed"
  end
end
