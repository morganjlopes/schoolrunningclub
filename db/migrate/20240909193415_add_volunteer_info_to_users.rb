class AddVolunteerInfoToUsers < ActiveRecord::Migration[7.0]
  def change
    add_column :users, :can_volunteer, :boolean
  end
end
