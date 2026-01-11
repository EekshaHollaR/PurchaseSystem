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

ActiveRecord::Schema[8.1].define(version: 2026_01_11_151500) do
  create_table "inventories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "lead_time_days", default: 0, null: false
    t.integer "safety_stock", default: 0, null: false
    t.integer "stock_quantity", default: 0, null: false
    t.datetime "updated_at", null: false
  end

  create_table "purchase_orders", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "expected_delivery_date"
    t.date "po_date", null: false
    t.string "product_name", default: "Primary Product"
    t.integer "quantity", null: false
    t.string "status", default: "pending"
    t.datetime "updated_at", null: false
    t.string "vendor_name", default: "Primary Vendor"
    t.index ["po_date"], name: "index_purchase_orders_on_po_date"
  end

  create_table "sales", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "date", null: false
    t.integer "quantity", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["date"], name: "index_sales_on_date"
  end
end
