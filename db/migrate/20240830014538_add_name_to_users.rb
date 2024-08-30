class AddNameToUsers < ActiveRecord::Migration[7.0]
  def change
    add_column    :users,    :first_name, :string
    add_column    :users,    :last_name,  :string
    add_column    :users,    :phone,      :string
    add_column    :users,    :uuid,       :string

    add_reference :users,    :ahoy_visit, foreign_key: true

  end
end
