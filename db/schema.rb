# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_12_01_195902) do
  create_table "fiber_contents", force: :cascade do |t|
    t.string "name"
    t.boolean "natural"
    t.boolean "washable"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "yarn_weights", force: :cascade do |t|
    t.string "name"
    t.integer "number"
    t.string "category"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "yarns", force: :cascade do |t|
    t.string "name"
    t.integer "yarn_weight_id", null: false
    t.integer "fiber_content_id", null: false
    t.string "color_type"
    t.string "color_family"
    t.float "grams_per_meter"
    t.float "length"
    t.integer "dye_lot"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["fiber_content_id"], name: "index_yarns_on_fiber_content_id"
    t.index ["yarn_weight_id"], name: "index_yarns_on_yarn_weight_id"
  end

  add_foreign_key "yarns", "fiber_contents"
  add_foreign_key "yarns", "yarn_weights"
end
