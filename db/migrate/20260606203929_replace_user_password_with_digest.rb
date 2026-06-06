class ReplaceUserPasswordWithDigest < ActiveRecord::Migration[8.1]
  def up
    add_column :users, :password_digest, :string

    # Migrate any existing plaintext passwords into bcrypt hashes so
    # current accounts keep working after the switch.
    User.reset_column_information
    User.find_each do |user|
      plaintext = user["password"]
      if plaintext.present?
        user.update_columns(password_digest: BCrypt::Password.create(plaintext))
      end
    end

    remove_column :users, :password
  end

  def down
    add_column :users, :password, :string
    remove_column :users, :password_digest
  end
end
