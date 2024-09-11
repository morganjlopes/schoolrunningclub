class CreateMeetingStudents < ActiveRecord::Migration[7.0]
  def change
    create_table :meeting_students do |t|
      t.references :meeting, null: false, foreign_key: true
      t.references :student, null: false, foreign_key: true
      t.datetime   :checkin_at
      t.datetime   :checkout_at
      t.integer    :laps_count
      t.integer    :distance_in_meters

      t.timestamps
    end
  end
end
