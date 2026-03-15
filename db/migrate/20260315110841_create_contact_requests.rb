class CreateContactRequests < ActiveRecord::Migration[8.1]
  def change
    create_table :contact_requests do |t|
      t.string :name, null: false
      t.string :email, null: false
      t.string :phone
      t.string :company, null: false
      t.string :service
      t.text :message, null: false
      t.string :status, default: "new"

      t.timestamps
    end
  end
end
