class CreateYarnWeights < ActiveRecord::Migration[8.1]
  def change
    create_table :yarn_weights do |t|
      t.integer :number
      t.string :category

      t.timestamps
    end
    add_index :yarn_weights, :number, unique: true
  end
end
