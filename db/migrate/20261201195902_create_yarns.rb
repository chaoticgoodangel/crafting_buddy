class CreateYarns < ActiveRecord::Migration[8.1]
  def change
    create_table :yarns do |t|
      t.string :name
      t.references :yarn_weight, null: false, foreign_key: true
      t.references :fiber_content, null: false, foreign_key: true
      t.string :color_type
      t.string :color_family
      t.float :grams_per_meter
      t.float :length
      t.integer :dye_lot

      t.timestamps
    end
  end
end
