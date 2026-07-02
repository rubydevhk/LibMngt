class CreateBooks < ActiveRecord::Migration[8.1]
  def change
    create_table :books do |t|
      t.references :author, null: false, foreign_key: true
      t.string :title, null: false
      t.string :isbn, null: false
      t.datetime :published_date
      t.timestamps
    end
  end
end
