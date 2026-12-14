class CreateProducts < ActiveRecord::Migration[7.1]
  def change
    create_table :products do |t|
      t.string :name
      t.date :expiry_date
      t.string :category
      t.date :purchase_date

      t.timestamps
    end
  end
end
