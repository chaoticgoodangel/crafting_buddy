class CreateYarnWeights < ActiveRecord::Migration[8.1]
  def change
    create_table :yarn_weights do |t|
      t.string :name
      t.integer :number
      t.string :category

      t.timestamps
    end
  end
end
