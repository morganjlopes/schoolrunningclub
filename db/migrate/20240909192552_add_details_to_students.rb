class AddDetailsToStudents < ActiveRecord::Migration[7.0]
  def change
    add_column :students, :tshirt_size, :string
    add_column :users,    :tshirt_size, :string
  end
end
