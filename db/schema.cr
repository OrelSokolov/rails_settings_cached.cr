require "active_record_cr"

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

ActiveRecord::Schema[8.1].define(version: 0) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "settings", force: :cascade do |t|
    t.string "var", null: false
    t.text "value"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["var"], name: "index_settings_on_var", unique: true
  end

  # Фантомная таблица NoTableSetting (spec): в БД её никогда нет — это и
  # тестируется (fallback table_exists? == false). Объявление нужно только
  # кодегенерации атрибутов; в старом db/schema.yml была та же запись.
  create_table "not-exist-settings", force: :cascade do |t|
    t.string "var", null: false
    t.text "value"
    t.datetime "created_at"
    t.datetime "updated_at"
  end
end
