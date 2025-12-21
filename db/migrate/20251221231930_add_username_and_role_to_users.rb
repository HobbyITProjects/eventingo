class AddUsernameAndRoleToUsers < ActiveRecord::Migration[7.0]
  def change
    add_column :users, :username, :string
    add_column :users, :role, :integer, default: 1, null: false

    add_index :users, :username, unique: true
    add_index :users, :role
  end
end