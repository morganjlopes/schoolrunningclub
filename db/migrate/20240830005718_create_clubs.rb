class CreateClubs < ActiveRecord::Migration[7.0]
  def change
    create_table :clubs do |t|
      t.references :ahoy_visit, foreign_key: true
      t.string     :name
      t.text       :description
      t.text       :rules
      t.integer    :default_lap_distance_in_meters
      t.string     :slug
      t.uuid       :uuid

      t.timestamps
    end
  end
end
