class CreateStudents < ActiveRecord::Migration[7.0]
  def change
    create_table :students do |t|
      t.references :club,       null: false, foreign_key: true
      t.references :user,                    foreign_key: true
      t.references :ahoy_visit,              foreign_key: true
      t.string     :first_name
      t.string     :last_name
      t.string     :grade
      t.integer    :total_distance_in_meters
      t.string     :slug
      t.uuid       :uuid

      t.timestamps
    end
  end
end
