class CreateFiberContents < ActiveRecord::Migration[8.1]
  def change
    create_table :fiber_contents do |t|
      t.string :name
      t.boolean :natural
      t.boolean :washable

      t.timestamps
    end
  end
end
