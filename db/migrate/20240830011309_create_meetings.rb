class CreateMeetings < ActiveRecord::Migration[7.0]
  def change
    create_table :meetings do |t|
      t.references :ahoy_visit, foreign_key: true
      t.references :club, null: false, foreign_key: true
      t.datetime   :start_at
      t.integer    :lap_distance_in_meters
      t.string     :slug
      t.uuid       :uuid

      t.timestamps
    end
  end
end
